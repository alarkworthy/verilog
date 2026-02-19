module student_add16(input [15:0] a, b, output [15:0] out);
    wire [14:0] carrywire;
    genvar i;
    generate
        for (i=0; i<16; i=i+1) begin
            if (i==0)
                student_full_adder fulladdbegin(
                    .a(a[0]),
                    .b(b[0]),
                    .c(1'b0),
                    .sum(out[0]),
                    .carry(carrywire[0])
                );
            else if(i<15)
                student_full_adder fulladdmid(
                    .a(a[i]),
                    .b(b[i]),
                    .c(carrywire[i-1]),
                    .sum(out[i]),
                    .carry(carrywire[i])
                );
            else
            student_full_adder fulladdend(
                    .a(a[15]),
                    .b(b[15]),
                    .c(carrywire[14]),
                    .sum(out[15]),
                    .carry()
            );
        end
    endgenerate
    // Implement a 16 bit adder (without using assign out = a + b)
endmodule
