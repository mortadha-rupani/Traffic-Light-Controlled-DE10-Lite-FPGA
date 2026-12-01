module binary_to_bcd(
	input A,
	input B,
	input C,
	input D,
	output BCD0,
	output BCD1,
	output BCD2,
	output BCD3,
	output BCD4
);
		assign BCD0 = D;
		assign BCD1 = (~A & C) | (A & B & ~C);
		assign BCD2 = (~A & B) | (B & C);
		assign BCD3 = (A & ~B & ~C);
		assign BCD4 = (A & B) | (A & C);

endmodule