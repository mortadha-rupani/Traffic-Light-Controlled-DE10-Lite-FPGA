module bcd_to_7seg(
	input A,
	input B,
	input C,
	input D,
	output [6:0] HEX
);

	assign HEX[0] = ((~A & ~B & ~C & D) | (~A & B & ~C & ~D));
	assign HEX[1] = ((~A & B & ~C & D) | (~A & B & C & ~D));
	assign HEX[2] = ((~A & ~B & C & ~D));
	assign HEX[3] = ((~A & ~B & ~C & D) | (~A & B & ~C & ~D) | (~A & B & C & D));
	assign HEX[4] = ((~A & ~B & ~C & D) | (~A & ~B & C & D) | (~A & B & ~C & ~D) | (~A & B & ~C & D) | (~A & B & C & D) | (A & ~B & ~C & D));
	assign HEX[5] = ((~A & ~B & ~C & D) | (~A & ~B & C & ~D) | (~A & ~B & C & D) | (~A & B & C & D));
	assign HEX[6] = ((~A & ~B & ~C & ~D) | (~A & ~B & ~C & D) | (~A & B & C & D));

endmodule
