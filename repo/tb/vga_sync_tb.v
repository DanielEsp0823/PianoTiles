`timescale 1ns / 1ps

module vga_sync_tb(
   
    );

    reg clk;                    
    reg reset;                  
    wire hsync;              
    wire vsync;                
    wire active_area;       
    wire [9:0] counter_x; 
    wire [9:0] counter_y; 


    vga_sync uut (
        .clk(clk),
        .reset(reset),
        .hsync(hsync),
        .vsync(vsync),
        .active_area(active_area),
        .counter_x(counter_x),
        .counter_y(counter_y)
    );

 
    always begin
        clk = 0; #5; clk = 1; #5; 
    end

 
    initial begin
        reset = 1;      
        #15;            
        reset = 0;       
    end

    initial begin  
        clk = 0;         
        reset = 0;     

        $display("Time\treset\tclk\thsync\tvsync\tactive_area\tcounter_x\tcounter_y");

        $monitor("%t\t%b\t%b\t%b\t%b\t%b\t%d\t%d", $time, reset, clk, hsync, vsync, active_area, counter_x, counter_y);

        #10 reset = 1;  
        #10 reset = 0; 

        #1000; 

        $finish;
    end

    initial begin
        uut.counter_x = 10'd0;
        uut.counter_y = 10'd0;
    end

endmodule
