`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 05:42:47 PM
// Design Name: 
// Module Name: pixel_generator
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


module pixel_generator(
// current pixel position from my VGA control
input [9:0] x,
input [9:0] y,
input video_on,

// position of my player paddle
input [9:0] player_x,
input [9:0] player_y,

// position of my opponent paddle
input [9:0] opponent_x,
input [9:0] opponent_y,

// position of my ball
input [9:0] ball_x,
input [9:0] ball_y,

// determines whether the current pixel is part of my initials
input initials_on,

// RGB color outputs for my VGA display
output reg [1:0] red,
output reg [1:0] green,
output reg [1:0] blue
    );
    
// similar combinational logic as my initial display
// determines which color to display based on the pixel
always @(*) begin
    // turn off the colors when outside of the visible portion of the screen
    if (video_on == 0) begin
        red = 2'b00;
        green = 2'b00;
        blue = 2'b00;
    end
    // display my initials in white when initials is high
    else if (initials_on == 1) begin
        red = 2'b11;
        green = 2'b11;
        blue = 2'b11;
    end
    // display my player paddle in light blue
    // paddle is 16 pixels wide and 80 pixels tall
    else if (x >= player_x && x < player_x + 16 &&
             y >= player_y && y < player_y + 80) begin
        red = 2'b00;
        green = 2'b10;
        blue = 2'b11;
    end
    // display my opponent paddle in green
    // same dimensions as my player paddle
    else if (x >= opponent_x && x < opponent_x + 16 &&
             y >= opponent_y && y < opponent_y + 80) begin
        red = 2'b00;
        green = 2'b11;
        blue = 2'b00;
    end
    // display my ball in white
    // ball is 12 pixels wide and 12 pixels tall
    else if (x >= ball_x && x < ball_x + 12 &&
             y >= ball_y && y < ball_y + 12) begin
        red = 2'b11;
        green = 2'b11;
        blue = 2'b11;
    end
    // display a gray center line dividing the playing field in half
    else if (x >= 318 && x < 322) begin
        red = 2'b01;
        green = 2'b01;
        blue = 2'b01;
    end
    // black background
    else begin
        red = 2'b00;
        green = 2'b00;
        blue = 2'b00;
    end
end
    
endmodule
