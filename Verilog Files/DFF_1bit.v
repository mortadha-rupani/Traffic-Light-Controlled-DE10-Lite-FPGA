module DFF_1bit(
    input CLK,
    input rst_n,
    input D,
    output reg Q
);

    always @(posedge CLK or negedge rst_n) begin
        if (!rst_n)
            Q <= 1'b0;
        else
            Q <= D;
    end

endmodule
