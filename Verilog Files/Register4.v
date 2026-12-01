module Register4(
    input CLK,
    input rst_n,
    input [3:0] D,
    output [3:0] Q
);

    DFF_1bit ff0(
		 CLK, 
		 rst_n, 
		 D[0], 
		 Q[0]
	 );
    DFF_1bit ff1(
		 CLK, 
		 rst_n, 
		 D[1], 
		 Q[1]
	 );
    DFF_1bit ff2(
		 CLK, 
		 rst_n, 
		 D[2], 
		 Q[2]
	 );
    DFF_1bit ff3(
		 CLK, 
		 rst_n, 
		 D[3], 
		 Q[3]
	 );

endmodule
