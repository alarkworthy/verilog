module student_full_adder(input a, b, c, output sum, carry);
    student_half_adder half1(
        .a(a),
        .b(b),
        .sum(sumwire),
        .carry(carrywire1)
    );
    student_half_adder half2(
        .a(sumwire),
        .b(c),
        .sum(sum),
        .carry(carrywire2)
    );
    student_or orgate(
        .a(carrywire1),
        .b(carrywire2),
        .out(carry)
    );
endmodule
