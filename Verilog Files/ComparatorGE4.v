module ComparatorGE4(
    input [3:0] A,
    input [3:0] B,
    output GE
);

    wire eq3, eq2, eq1, eq0;
    wire gt3, gt2, gt1, gt0;

    xnor(eq3, A[3], B[3]);
    xnor(eq2, A[2], B[2]);
    xnor(eq1, A[1], B[1]);
    xnor(eq0, A[0], B[0]);

    wire not_b3, not_b2, not_b1, not_b0;
    not(not_b3, B[3]);
    not(not_b2, B[2]);
    not(not_b1, B[1]);
    not(not_b0, B[0]);

    and(gt3, A[3], not_b3);
    and(gt2, A[2], not_b2);
    and(gt1, A[1], not_b1);
    and(gt0, A[0], not_b0);

    wire t2, t1, t0, all_eq;

    and(t2, eq3, gt2);
    and(t1, eq3, eq2, gt1);
    and(t0, eq3, eq2, eq1, gt0);
    and(all_eq, eq3, eq2, eq1, eq0);

    or(GE, gt3, t2, t1, t0, all_eq);

endmodule