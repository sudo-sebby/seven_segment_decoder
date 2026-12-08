module seven_segment_decoder (
    input  wire [1:0] sw,
    output wire [6:0] seg,
    output wire [7:0] an,
    output wire       dp
);

    wire A;
    wire B;

    assign A = sw[1];
    assign B = sw[0];

    // Enable only the rightmost digit. Active-low.
    assign an = 8'b11111110;

    // Decimal point OFF.
    assign dp = 1'b1;

    // Segment outputs: 0 = ON, 1 = OFF.
    assign seg[0] = (~A) & B;  // a: top
    assign seg[1] = 1'b0;      // b: upper right
    assign seg[2] = A & (~B);  // c: lower right
    assign seg[3] = (~A) & B;  // d: bottom
    assign seg[4] = B;         // e: lower left
    assign seg[5] = A | B;     // f: upper left
    assign seg[6] = ~A;        // g: middle

endmodule