module student_and (input a, b, output out);
  nand_gate nandg(
    .a(a),
    .b(b),
    .out(outwire)
  );
  student_not notg(
    .in(outwire),
    .out(out)
  );
    /*
    * a, b | out || nand | not
    * 0, 0 | 0   || 1    | 0
    * 0, 1 | 0   || 1    | 0
    * 1, 0 | 0   || 1    | 0
    * 1, 1 | 1   || 0    | 1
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
module student_and16 (input [15:0] a, b, output [15:0] out);
    genvar i;
    generate
        for (i=0; i<16; i=i+1) begin
          student_and andg (
            .a(a[i]),
            .b(b[i]),
            .out(out[i])
          );
        end
    endgenerate
endmodule
