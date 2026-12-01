module CounterUnit (
    input CLK,
    input [3:0] Setting,
    input rst_n,
    output [3:0] Count
);

    wire [3:0] inc_count;     // Count + 1 value
    wire unused_cout;         // Carry-out from adder
    wire wrap_to_zero;        // High when Count has reached Setting
    wire [3:0] next_count;    // Value to be loaded into Register4

    // Increment current count by 1
    FourBitFullAdder inc0(
        Count,
        4'b0001,
        1'b0,
        inc_count,
        unused_cout
    );

    // Compare current Count with Setting
    // wrap_to_zero = 1 when Count >= Setting
    ComparatorGE4 cmp0(
        Count,
        Setting,
        wrap_to_zero
    );

    // Select next counter value
    // If wrap_to_zero = 0, next_count = inc_count
    // If wrap_to_zero = 1, next_count = 0000
    Mux2to1_4bit mux0(
        inc_count,
        4'b0000,
        wrap_to_zero,
        next_count
    );

    // Store selected next count on clock edge
    // Reset clears Count to 0000 through Register4
    Register4 reg0(
        CLK,
        rst_n,
        next_count,
        Count
    );

endmodule