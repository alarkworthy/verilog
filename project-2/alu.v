module student_alu(
    input [15:0] x, y,
    input zx, nx, zy, ny, f, no,
    output [15:0] out,
    output zr, ng
);

// zx and zy are zeroing
// zx then nx, so zero then negate

wire [15:0] zx_wire, not_zx_wire, nx_wire, zy_wire, not_zy_wire, ny_wire,
    x_plus_y, x_and_y, f_wire, not_f_wire;

//zx
student_mux16 mux_zx(
    .a(x),
    .b(16'b0000000000000000),
    .sel(zx),
    .out(zx_wire)
);

//nx

student_not16 not_nx(
    .in(zx_wire),
    .out(not_zx_wire)
);

student_mux16 mux_nx(
    .a(zx_wire),
    .b(not_zx_wire),
    .sel(nx),
    .out(nx_wire)
);

//zy

student_mux16 mux_zy(
    .a(y),
    .b(16'b0000000000000000),
    .sel(zy),
    .out(zy_wire)
);
//ny

student_not16 not_ny(
    .in(zy_wire),
    .out(not_zy_wire)
);

student_mux16 mux_ny(
    .a(zy_wire),
    .b(not_zy_wire),
    .sel(ny),
    .out(ny_wire)
);

// x + y

student_add16 addxy(
    .a(nx_wire),
    .b(ny_wire),
    .out(x_plus_y)
);

// x & y

student_and16 andxy(
    .a(nx_wire),
    .b(ny_wire),
    .out(x_and_y)
);

// select f

student_mux16 mux_f(
    .a(x_and_y),
    .b(x_plus_y),
    .sel(f),
    .out(f_wire)
);

// if no !out
student_not16 not_f(
    .in(f_wire),
    .out(not_f_wire)
);

student_mux16 mux_neg_out(
    .a(f_wire),
    .b(not_f_wire),
    .sel(no),
    .out(out)
);

// out == 0 then zr = 1 else zr = 0

student_or8way or0_7bits(
    .in(out[7:0]),
    .out(bit0_7_wire)
);

student_or8way or8_15bits(
    .in(out[15:8]),
    .out(bit8_15_wire)
);

student_or out_or(
    .a(bit0_7_wire),
    .b(bit8_15_wire),
    .out(zr_wire)
);

student_not zr_not(
    .in(zr_wire),
    .out(zr)
);
// out < 0 then ng = 1 else ng = 0

student_mux ng_mux(
    .a(1'b0),
    .b(1'b1),
    .sel(out[15]),
    .out(ng)
);

endmodule
