module Mux2to1_4bit(
    input [3:0] d0,
    input [3:0] d1,
    input s,
    output [3:0] y
);

    Mux2to1_1bit m0(
		 d0[0], 
		 d1[0], 
		 s, 
		 y[0]
	 );
    Mux2to1_1bit m1(
		 d0[1], 
		 d1[1], 
		 s, 
		 y[1]
	 );
    Mux2to1_1bit m2(
		 d0[2], 
		 d1[2], 
		 s, 
		 y[2]
	 );
    Mux2to1_1bit m3(
		 d0[3], 
		 d1[3], 
		 s, 
		 y[3]
	 );

endmodule
