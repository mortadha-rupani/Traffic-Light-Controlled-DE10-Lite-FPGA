`timescale 1ns/100ps

module binary_to_bcd_tb;
	reg A,B,C,D;
	wire BCD0,BCD1,BCD2,BCD3,BCD4;
	
binary_to_bcd dut(
	A,B,C,D,
	BCD0,BCD1,BCD2,BCD3,BCD4
);


integer i;
initial begin

for(i = 0; i < 16; i = i + 1) begin
		{A,B,C,D} = i;
		#10;
		end
		$stop;
end
endmodule
