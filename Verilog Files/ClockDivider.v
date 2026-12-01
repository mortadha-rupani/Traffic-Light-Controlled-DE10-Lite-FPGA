module ClockDivider (
	input CLK_50MHz, 
	input rst_n,
	output reg CLK_1Hz,
	output reg CLK_sync  // used here as visible 2 Hz blink clock
);

	reg [25:0] count_1Hz;
	reg [23:0] count_sync;

	wire hit_1Hz;
	wire hit_sync;

	// Comparator outputs
	assign hit_1Hz = (count_1Hz == 26'd24999999);
	assign hit_sync = (count_sync == 24'd12499999);

	always @(posedge CLK_50MHz or negedge rst_n) begin
		if (!rst_n) begin
			count_1Hz  <= 26'd0;
			count_sync <= 24'd0;
			CLK_1Hz    <= 1'b0;
			CLK_sync   <= 1'b0;
		end
		else begin
			// 1 Hz clock generation
			if (hit_1Hz) begin
				count_1Hz <= 26'd0;
				CLK_1Hz   <= ~CLK_1Hz;
			end
			else begin
				count_1Hz <= count_1Hz + 26'd1;
			end

			// 2 Hz blink clock generation
			if (hit_sync) begin
				count_sync <= 24'd0;
				CLK_sync   <= ~CLK_sync;
			end
			else begin
				count_sync <= count_sync + 24'd1;
			end
		end
	end

endmodule
