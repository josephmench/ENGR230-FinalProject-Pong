`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 05:30:10 PM
// Design Name: 
// Module Name: initials_display_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module initials_display_tb();

    //inputs to control
    reg [9:0] x;
    reg [9:0] y;
    
    //outputs to test
    wire initials_on;
    
    initials_display U5 (
        .x(x),
        .y(y),
        .initials_on(initials_on)
    );
    
    initial begin
        // testing a pixel outside of my initials
        x = 0;
        y = 0;
        #40;

        // testing the right vertical line of my J
        x = 27;
        y = 20;
        #40;

        // testing the bottom line of my J
        x = 20;
        y = 35;
        #40;

        // testing the left hook of my J
        x = 12;
        y = 28;
        #40;

        // testing the empty space within my J
        x = 20;
        y = 20;
        #40;

        // testing the left vertical line of my M
        x = 48;
        y = 30;
        #40;

        // testing the right vertical line of my M
        x = 72;
        y = 30;
        #40;

        // testing the downward diagonal of my M
        x = 52;
        y = 16;
        #40;

        x = 56;
        y = 20;
        #40;

        // testing the center of my M
        x = 60;
        y = 24;
        #40;

        // testing the upward diagonal of my M
        x = 64;
        y = 20;
        #40;

        x = 68;
        y = 16;
        #40;

        // testing the empty space within my M
        x = 60;
        y = 30;
        #40;

        // testing the space between my initials
        x = 38;
        y = 20;
        #40;

        // testing the boundary of my J
        x = 29;
        y = 37;
        #40;

        // testing a pixel directly outside the boundary
        x = 30;
        y = 37;
        #40;

        $finish;
    end

    
endmodule
