`timescale 1ns / 1ps

module BCD7seg_tb(

    );
    reg [3:0] bcd;
    wire [7:0] seg;
    
    BCD7seg uut (
        .bcd(bcd),
        .seg(seg)
    );
    
    // Test all possible BCD values (0 to 9) & default value
    initial begin
        bcd = 4'b0000;
        #10;
        $display("BCD: %b, Segments: %b", bcd, seg);
        
        bcd = 4'b0001;
        #10;
        $display("BCD: %b, Segments: %b", bcd, seg);
        
        bcd = 4'b0010;
        #10;
        $display("BCD: %b, Segments: %b", bcd, seg);
        
        bcd = 4'b0011;
        #10;
        $display("BCD: %b, Segments: %b", bcd, seg);
        
        bcd = 4'b0100;
        #10;
        $display("BCD: %b, Segments: %b", bcd, seg);
        
        bcd = 4'b0101;
        #10;
        $display("BCD: %b, Segments: %b", bcd, seg);
        
        bcd = 4'b0110;
        #10;
        $display("BCD: %b, Segments: %b", bcd, seg);
        
        bcd = 4'b0111;
        #10;
        $display("BCD: %b, Segments: %b", bcd, seg);
        
        bcd = 4'b1000;
        #10;
        $display("BCD: %b, Segments: %b", bcd, seg);
        
        bcd = 4'b1001;
        #10;
        $display("BCD: %b, Segments: %b", bcd, seg);
        
        bcd = 4'b1111;
        #10;
        $display("BCD: %b, Segments: %b", bcd, seg);
        
        $finish;
    end
    
endmodule
