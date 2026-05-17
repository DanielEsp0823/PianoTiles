`timescale 1ns / 1ps

module button_handler_tb(
    
    );

    reg clk;
    reg reset;
    reg [6:0] noisy_btns;

    wire [6:0] clean_btns;
    
    button_handler uut (
        .clk(clk),
        .reset(reset),
        .noisy_btns(noisy_btns),
        .clean_btns(clean_btns)
    );

    always begin
        clk = 0; #10; clk = 1; #10;
    end

    initial begin
        reset = 1;
        noisy_btns = 7'b1111111; 
        #50 reset = 0;  


        // Test case 1: Reset the system and verify outputs
        #10;
        reset = 1;                  
        noisy_btns = 7'b1111111;    
        #50;
        reset = 0;               
        #50;

        // Test case 2: Simulate noise on all buttons
        // Press all buttons at once with noise
        noisy_btns = 7'b0000000;    // All buttons pressed (active low, noisy)
        #100;                      // Wait for debounce
        noisy_btns = 7'b1111111;    // Release all buttons (noise)
        #100;                      // Wait for debounce

        // Test case 3: Press and release individual buttons with noise
        noisy_btns = 7'b0000001;    // Press button 0
        #50;
        noisy_btns = 7'b1111111;    // Release button 0
        #50;
        noisy_btns = 7'b0000010;    // Press button 1
        #50;
        noisy_btns = 7'b1111111;    // Release button 1
        #50;
        noisy_btns = 7'b0000100;    // Press button 2
        #50;
        noisy_btns = 7'b1111111;    // Release button 2
        #50;
        noisy_btns = 7'b0001000;    // Press button 3
        #50;
        noisy_btns = 7'b1111111;    // Release button 3
        #50;
        noisy_btns = 7'b0010000;    // Press button 4
        #50;
        noisy_btns = 7'b1111111;    // Release button 4
        #50;
        noisy_btns = 7'b0100000;    // Press button 5
        #50;
        noisy_btns = 7'b1111111;    // Release button 5
        #50;
        noisy_btns = 7'b1000000;    // Press button 6
        #50;
        noisy_btns = 7'b1111111;    // Release button 6
        #50;

        reset = 1; 
        #50;
        reset = 0;                  
        noisy_btns = 7'b1111111;    
        #100;                       

        $finish;
    end

endmodule
