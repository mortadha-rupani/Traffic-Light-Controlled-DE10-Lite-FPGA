module StateDecode(
	input [1:0] State,
	output Red,
	output Amber,
	output Green
);

	wire not_State1;
	wire not_State0;

	not(not_State1, State[1]);
	not(not_State0, State[0]);

	and(Red, not_State1, not_State0);

	buf(Amber, State[0]);

	and(Green, State[1], not_State0);

endmodule