module student_not (input in, output out);
    nand_gate ng(
        .a(in),
        .b(in),
        .out(out)
    );
    /*
    * in in | nand(a,b)
    * 0|0   | 1
    * 1|1   | 0
    */
endmodule

/*
 * Using your single-bit solution above, create a 16-bit version here.
 */
module student_not16 (input [15:0] in, output [15:0] out);
    genvar i;
    generate
        for (i=0; i<16; i=i+1) begin
            student_not sn (
                .in(in[i]),
                .out(out[i])
            );
            // Use your student_not gate here for each bit in the vectors
        end
    endgenerate
endmodule
