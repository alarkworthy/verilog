module student_mux (input a, b, input sel, output out);
    student_not selnot(
        .in(sel),
        .out(notsel)
    );

    student_and aand(
        .a(a),
        .b(notsel),
        .out(aandwire)
    );

    student_and band(
        .a(b),
        .b(sel),
        .out(bandwire)
    );

    student_or orboth(
        .a(aandwire),
        .b(bandwire),
        .out(out)
    );
    /*
    * Develop your solution here.
    * You can use NAND (nand_gate) or any gate you've already created
    * (student_xyz).
    * Please don't use built-in versions of the gate you are modeling.
    */
    /*
    * a and not sel -> g1
    * b and sel -> g2
    * g1 or g2 -> out
    * a | b | s | o
    * 0 | 0 | 0 | 0
    * 0 | 0 | 1 | 0
    * 0 | 1 | 0 | 0
    * 1 | 0 | 0 | 1
    * 0 | 1 | 1 | 1
    * 1 | 1 | 0 | 1
    * 1 | 0 | 1 | 0
    * 1 | 1 | 1 | 1
    * (a and !sel) or (b and sel)
    * a*!sel + b*sel
    * a*!b*!s
    * !a*b*s
    * a b !s
    * a b s | a and b
    *
    */
endmodule

/*
 * Using your single-bit solution above, create a 16-bit version here.
 */
module student_mux16 (input [15:0] a, b, input sel, output [15:0] out);
    genvar i;
    generate
        for (i=0; i<16; i=i+1) begin
            student_mux muxgate (
                .a(a[i]),
                .b(b[i]),
                .sel(sel),
                .out(out[i])
            );
            // Use your student_mux gate here for each bit in the vectors
        end
    endgenerate
endmodule

/*
 * Using your 16-bit solution above, create a version that accepts four inputs.
 */
module student_mux4way16 (input [15:0] a, b, c, d, input [1:0] sel, output [15:0] out);
    wire [15:0] muxabwire;
    wire [15:0] muxcdwire;
    student_mux16 muxab(
        .a(a),
        .b(b),
        .sel(sel[0]),
        .out(muxabwire)
    );
    student_mux16 muxcd(
        .a(c),
        .b(d),
        .sel(sel[0]),
        .out(muxcdwire)
    );
    student_mux16 muxwhole(
        .a(muxabwire),
        .b(muxcdwire),
        .sel(sel[1]),
        .out(out)
    );
    // Your solution here
endmodule

/*
 * Using your four-way solution above, create a version that accepts eight inputs.
 */
module student_mux8way16 (input [15:0] a, b, c, d, e, f, g, h, input [2:0] sel, output [15:0] out);
    wire [15:0] abcd, efgh;
    student_mux4way16 abcdmux(
        .a(a),
        .b(b),
        .c(c),
        .d(d),
        .sel(sel[1:0]),
        .out(abcd)
    );
    student_mux4way16 efghmux(
        .a(e),
        .b(f),
        .c(g),
        .d(h),
        .sel(sel[1:0]),
        .out(efgh)
    );
    student_mux16 muxwhole(
        .a(abcd),
        .b(efgh),
        .sel(sel[2]),
        .out(out)
    );
endmodule
