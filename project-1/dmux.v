module student_dmux (input in, input sel, output a, b);
    student_not notsel(
      .in(sel),
      .out(notselwire)
    );

    student_and agate(
      .a(in),
      .b(notselwire),
      .out(a)
    );

    student_and bgate(
      .a(in),
      .b(sel),
      .out(b)
    );
    /*
    * Develop your solution here.
    * You can use NAND (nand_gate) or any gate you've already created
    * (student_xyz).
    * Please don't use built-in versions of the gate you are modeling.
    */
endmodule

/*
 * Using your solution above, create a version that has four outputs.
 */
/*
* 00 a
* 01 b
* 10 c
* 11 d
*/
module student_dmux4way (input in, input [1:0] sel, output a, b, c, d);
  student_not notab(
    .in(sel[1]),
    .out(notselzero)
  );
  student_and aband(
    .a(in),
    .b(notselzero),
    .out(abandwire)
  );
  student_and cdand(
    .a(in),
    .b(sel[1]),
    .out(cdandwire)
  );
  student_dmux abdmux(
    .in(abandwire),
    .sel(sel[0]),
    .a(a),
    .b(b)
  );
  student_dmux cddmux(
    .in(cdandwire),
    .sel(sel[0]),
    .a(c),
    .b(d)
  );
endmodule

/*
 * Using your four-way solution above, create a version that has eight outputs.
 * The control bit for abcd vs efgh is sel[2]
 */
module student_dmux8way (input in, input [2:0] sel, output a, b, c, d, e, f, g, h);
  student_not notabcd(
    .in(sel[2]),
    .out(notselzero)
  );
  student_and abcdand(
    .a(in),
    .b(notselzero),
    .out(abcdwire)
  );
  student_and efghand(
    .a(in),
    .b(sel[2]),
    .out(efghwire)
  );
  student_dmux4way abcdgate (
    .in(abcdwire),
    .sel(sel[1:0]),
    .a(a),
    .b(b),
    .c(c),
    .d(d)
  );
  student_dmux4way efghgate (
    .in(efghwire),
    .sel(sel[1:0]),
    .a(e),
    .b(f),
    .c(g),
    .d(h)
  );
endmodule
