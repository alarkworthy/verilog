module student_or (input a, b, output out);
    student_not nota(
        .in(a),
        .out(awire)
    );
    student_not notb(
        .in(b),
        .out(bwire)
    );
    nand_gate ng(
        .a(awire),
        .b(bwire),
        .out(out)
    );
    /*
    * a, b | out || not(a) || not(b) || nand(not(a),not(b))
    * 0, 0 | 0   || 1      || 1      || 0
    * 0, 1 | 1   || 1      || 0      || 1
    * 1, 0 | 1   || 0      || 1      || 1
    * 1, 1 | 1   || 0      || 0      || 1
    * nand(nand(a,a), nand(b,b))
    */
    /*
    * Develop your solution here.
    * You can use NAND (nand_gate) or any gate you've already created
    * (student_xyz).
    * Please don't use built-in versions of the gate you are modeling.
    */
endmodule

/*
 * Using your single-bit solution above, create a 16-bit version here.
 */
module student_or16 (input [15:0] a, b, output [15:0] out);
    genvar i;
    generate
        for (i=0; i<16; i=i+1) begin
            student_or orgate (
                .a(a[i]),
                .b(b[i]),
                .out(out[i])
            );
            // Use your student_or gate here for each bit in the vectors
        end
    endgenerate
endmodule

/*
 * Using your single-bit solution above, create gate that uses a vector of
 * booleans as an input.
 * If any of the bits of `in` are `1`, the output should be `1`.
 *
 * There are several ways of approaching this, but I recommend using a for
 * loop in some way to reduce repeated code.
 */
module student_or8way (input [7:0] in, output out);
    wire temp [3:0];
    wire wire01or23;
    wire wire45or67;
    genvar i;
    generate
        for (i=0; i<8; i=i+2) begin
            student_or orgate (
                .a(in[i]),
                .b(in[i+1]),
                .out(temp[i/2])
            );
            // Use your student_or gate here for each bit in the input vector
        end
    endgenerate
    student_or orgate1 (
        .a(temp[0]),
        .b(temp[1]),
        .out(wire01or23)
    );
    student_or orgate2 (
        .a(temp[2]),
        .b(temp[3]),
        .out(wire45or67)
    );
    student_or orgate3 (
        .a(wire01or23),
        .b(wire45or67),
        .out(out)
    );
endmodule
