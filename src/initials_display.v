`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 04:41:41 PM
// Design Name: 
// Module Name: initials_display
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


module initials_display(
input [9:0] x, // current horizontal pixel position from my VGA control
input [9:0] y, // current vertical pixel position from my VGA control

// determines whether he current pixel is part of my initials
output reg initials_on
);

//similar combinational logic as video_on in VGA control to check if the current pixel is within where I want my initials

// letters will be 28 pixels tall and have a thickness of 4

// My initials will look like this:
//
//     #    #     #
//     #    ##   ##
//     #    # # # #
//     #    #  #  #
// #   #    #     #
// #   #    #     #
// #####    #     #

always @(*) begin
    // right vertical line of my J
    if (x >= 26 && x < 30 && y >= 10 && y < 38)
        initials_on = 1;
    // bottom line of my J, 20 pixels wide
    else if (x >= 10 && x < 30 && y >= 34 && y < 38)
        initials_on = 1;
    // left vertical line of my J which connects to the bottom line
    else if (x >= 10 && x < 14 && y >= 26 && y < 38)
        initials_on = 1;
    // left vertical line of my M, same height and thickness as my J
    else if (x >= 46 && x < 50 && y >= 10 && y < 38)
        initials_on = 1;
    // right vertical line of my M
    else if (x >= 70 && x < 74 && y >= 10 && y < 38)
        initials_on = 1;  
    // middle of my M consists of five 4 x 4 pixel squares
    
    // downward diagonal, increasing both x and y
    else if (x >= 50 && x < 54 && y >= 14 && y < 18)
        initials_on = 1;
    else if (x >= 54 && x < 58 && y >= 18 && y < 22)
        initials_on = 1;
    else if (x >= 58 && x < 62 && y >= 22 && y < 26)
        initials_on = 1;
    
    // upward diagonal, increasing x and decreasing y
    else if (x >= 62 && x < 66 && y >= 18 && y < 22)
        initials_on = 1;
    else if (x >= 66 && x < 70 && y >= 14 && y < 18)
        initials_on = 1;
    else  
        initials_on = 0; // pixel isnt within my initials
end

endmodule
