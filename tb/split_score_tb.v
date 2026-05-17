`timescale 1ns / 1ps

module split_score_tb(

    );

    reg [11:0] score;
    wire [3:0] ones, tens, hundreds, thousands;

    split_score uut (
        .score(score),
        .ones(ones),
        .tens(tens),
        .hundreds(hundreds),
        .thousands(thousands)
    );

    // Test process
    initial begin
        $display("Time\tscore\t\tones\ttens\thundreds\tthousands");

        score = 12'd0;       // Test: score = 0
        #15;
        $display("%0t\t%0d\t\t%0d\t%0d\t%0d\t\t%0d", $time, score, ones, tens, hundreds, thousands);

        score = 12'd15;      // Test: score = 15
        #20;
        $display("%0t\t%0d\t\t%0d\t%0d\t%0d\t\t%0d", $time, score, ones, tens, hundreds, thousands);

        score = 12'd134;     // Test: score = 134
        #25;
        $display("%0t\t%0d\t\t%0d\t%0d\t%0d\t\t%0d", $time, score, ones, tens, hundreds, thousands);

        score = 12'd505;     // Test: score = 505
        #30;
        $display("%0t\t%0d\t\t%0d\t%0d\t%0d\t\t%0d", $time, score, ones, tens, hundreds, thousands);

        score = 12'd2205;    // Test: score = 2205
        #35;
        $display("%0t\t%0d\t\t%0d\t%0d\t%0d\t\t%0d", $time, score, ones, tens, hundreds, thousands);

        score = 12'd4756;    // Test: score = 4756
        #40;
        $display("%0t\t%0d\t\t%0d\t%0d\t%0d\t\t%0d", $time, score, ones, tens, hundreds, thousands);

        score = 12'd8239;    // Test: score = 8239
        #45;
        $display("%0t\t%0d\t\t%0d\t%0d\t%0d\t\t%0d", $time, score, ones, tens, hundreds, thousands);

        score = 12'd3999;    // Test: score = 3999
        #50;
        $display("%0t\t%0d\t\t%0d\t%0d\t%0d\t\t%0d", $time, score, ones, tens, hundreds, thousands);

        score = 12'd7642;    // Test: score = 7642
        #55;
        $display("%0t\t%0d\t\t%0d\t%0d\t%0d\t\t%0d", $time, score, ones, tens, hundreds, thousands);

        score = 12'd1234;    // Test: score = 1234
        #60;
        $display("%0t\t%0d\t\t%0d\t%0d\t%0d\t\t%0d", $time, score, ones, tens, hundreds, thousands);

        $finish;
    end

endmodule
