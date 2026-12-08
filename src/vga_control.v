`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 10:42:46 AM
// Design Name: 
// Module Name: vga_control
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


module vga_control(
    input clk, //25 MHz clock for pixels
    input reset, // resets the counters to zero
    
    output reg hsync, // this will synchronize the horizontal rows
    output reg vsync, // this will synchronize the vertical frames
    
    // horizontal counter needs to count from 0 - 799 this include the space that doesn't display on the screen
    // this is why we need to have 10 bits because it needs to be able to count up to 799
    output reg [9:0] x, // this is the position of the pixel in the horizontal
    
    // vertical counter needs to count from 0 - 524 this includes the space that doesn't display on the screen
    // this is why we need to have 10 bits because it needs to be able to count up to 524
    output reg [9:0] y, // this is the position of the pixel in the vertical
    
    // x and y are registers because we need to store the counter values between clock cycles
    
    output reg video_on, // this is going to account for the displayable 640x480 area so this is high when it is within there
    output reg frame_en // this allows tracking of frame and allows my paddles and ball to move per frame rather than with the clock cycle
    
    // should be able to reuse the clock divider from lab 11 but count to 799 rather than 99999
    );
    
    //clock divider added from lab 11, adjusted to my variables and parameters for horizontal counting
    always @(posedge clk) begin
            if (reset)
                x <= 0; // resets the horizontal position to zero
            else if (x == 799)
                x <= 0; // we reached the end of the row so we start at the beginning again
            else
                x <= x + 1; // moves to the next pixel with each clock cycle
    end
    
    //concept is from ones and tens counter in LE11, however the vertical is like the tens and incrememnts once horizontal completes its cycle
    //this is needed as the screen displays one pixel at a time from left to right
    always @(posedge clk) begin
            if (reset)
                y <= 0; // resets the vertical position to zero
            else if (x == 799) begin
                if (y == 524)
// using standard VGA timing of 525 total rows rather than
// the 521 listed in the Basys3 reference manual
// counting from 0 to 524 accounts for all 525 rows
                    y <= 0; // we reached the end of the frame so we start at the top again
                else
                    y <= y + 1; // moves down to the next row
            end
        end
        
    // this is the horizontal synchronization using the VGA timing from the reference manual
    // the sync signal needs to be low from 656-751 and high everywhere else
    always @(*) begin
    if (x >= 656 && x < 752)
        hsync = 0;
    else
        hsync = 1;
    end
     
    // vertical synchronization works the same way but uses the vertical counter
    // the sync signal needs to be low for rows 490 and 491
    always @(*) begin
    if (y >= 490 && y < 492)
        vsync = 0;
    else
        vsync = 1;
    end     
    
    // this determines whether the current pixel is within the visible portion of the screen
    // must be within 640 x 480 this also will turn off colors whenoutside the visible region
    always @(*) begin
    if (x < 640 && y < 480)
        video_on = 1;
    else
        video_on = 0;
    end
    
    // when both counters are at their MAX frame_En becomes high this will allow the paddles 
    // and ball to update after each frame is displayed rather than moving with the clock cyckle
    always @(*) begin
    if (x == 799 && y == 524)
        frame_en = 1;
    else
        frame_en = 0;
    end
    
endmodule
