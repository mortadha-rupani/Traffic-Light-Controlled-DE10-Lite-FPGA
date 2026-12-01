`timescale 1ns/100ps

module bcd_to_7seg_tb;
	reg A,B,C,D;
	wire [6:0]HEX;
	
bcd_to_7seg dut(
	A,B,C,D,
	HEX
);


integer i;
initial begin

for(i = 0; i < 10; i = i + 1) begin
		{A,B,C,D} = i;
		#10;
		end
		$stop;
end
endmodule
