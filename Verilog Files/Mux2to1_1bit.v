module Mux2to1_1bit(
    input d0,
    input d1,
    input s,
    output y
);

    wire s_n;
    wire w0;
    wire w1;

    not(s_n, s);
    and(w0, d0, s_n);
    and(w1, d1, s);
    or(y, w0, w1);

endmodule