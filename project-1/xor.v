module student_xor (input a, b, output out);
    nand_gate ng1(
        .a(a),
        .b(b),
        .out(ng1wire)
    );
    nand_gate ng2(
        .a(ng1wire),
        .b(b),
        .out(ng2wire)
    );
    nand_gate ng3(
        .a(a),
        .b(ng1wire),
        .out(ng3wire)
    );
    nand_gate ng4(
        .a(ng2wire),
        .b(ng3wire),
        .out(out)
    );
    /*
    *      |     || 1         | 2         | 3         | 4
    * a, b | xor || nand(a,b) | nand(1,b) | nand(a,1) | nand(2,3)
    * 0, 0 | 0   || 1         | 1         | 1         | 0
    * 0, 1 | 1   || 1         | 0         | 1         | 1
    * 1, 0 | 1   || 1         | 1         | 0         | 1
    * 1, 1 | 0   || 0         | 1         | 1         | 0
    * and(or, nand)
    * and(nand(not(a),not(b)), nand(a,b))
    * and(nand(nand(a,a),nand(b,b)), nand(a,b))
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
module student_xor16 (input [15:0] a, b, output [15:0] out);
    genvar i;
    generate
        for (i=0; i<16; i=i+1) begin
            student_xor xorgate (
                .a(a[i]),
                .b(b[i]),
                .out(out[i])
            );
        end
    endgenerate
endmodule
