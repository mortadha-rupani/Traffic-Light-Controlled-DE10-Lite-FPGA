module PedestrianRequestLatch(
	input CLK,
	input rst_n,
	input PedButton,
	input ClearRequest,
	output PedRequest
);

	wire request_or_button;

	wire next_request;

	or(request_or_button, PedRequest, PedButton);

	// If ClearRequest = 0, next_request = request_or_button
	// If ClearRequest = 1, next_request = 0
	// This clears the stored pedestrian request after it has been served
	Mux2to1_1bit clear_mux(
		request_or_button,
		1'b0,
		ClearRequest,
		next_request
	);

	// D flip-flop stores the pedestrian request
	// rst_n clears the request on reset
	DFF_1bit request_ff(
		CLK,
		rst_n,
		next_request,
		PedRequest
	);

endmodule