`timescale 1ns / 1ps

module tb_seven_segment_decoder;

    reg  [1:0] sw;
    wire [6:0] seg;
    wire [7:0] an;
    wire       dp;

    integer errors;

    // Connect the testbench to our actual circuit.
    seven_segment_decoder dut (
        .sw(sw),
        .seg(seg),
        .an(an),
        .dp(dp)
    );

    // Apply an input, wait, then check the outputs.
    task check_digit;
        input [1:0] switches;
        input [6:0] expected_segments;
        begin
            sw = switches;
            #10;

            if (seg !== expected_segments ||
                an  !== 8'b11111110 ||
                dp  !== 1'b1) begin

                errors = errors + 1;
                $display(
                    "FAIL: sw=%b seg=%b expected=%b an=%b dp=%b",
                    sw, seg, expected_segments, an, dp
                );
            end
            else begin
                $display("PASS: sw=%b seg=%b", sw, seg);
            end
        end
    endtask

    initial begin
        errors = 0;

        // Segment bit order: g f e d c b a
        // Active-low: 0 = ON, 1 = OFF
        check_digit(2'b00, 7'b1000000); // 0
        check_digit(2'b01, 7'b1111001); // 1
        check_digit(2'b10, 7'b0100100); // 2
        check_digit(2'b11, 7'b0110000); // 3

        if (errors == 0)
            $display("ALL FOUR TESTS PASSED");
        else
            $display("FAILED: %0d test(s)", errors);

        $finish;
    end

endmodule