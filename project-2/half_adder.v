module student_half_adder(input a, b, output sum, carry);
    nand_gate ng1(
        .a(a),
        .b(b),
        .out(ng1wire)
    );

    student_not notg(
        .in(ng1wire),
        .out(sum)
    );

    nand_gate ng2(
        .a(ng1wire),
        .b(b),
        .out(ng2wire)
    );
    nand_gate ng3(
        .a(ng1wire),
        .b(a),
        .out(ng3wire)
    );
    nand_gate ng4(
        .a(ng2wire),
        .b(ng3wire),
        .out(carry)
    );

endmodule
