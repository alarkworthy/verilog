module student_inc16(input [15:0] in, output [15:0] out);
    // Implement an incrementer (without using assign out = in + 1)
    // Details in the textbook.
    student_add16 add16g(
        .a(in),
        .b(16'b0000000000000001),
        .out(out)
    );
endmodule
