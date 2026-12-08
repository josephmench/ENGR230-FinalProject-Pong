`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 11:39:15 AM
// Design Name: 
// Module Name: player_control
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


module player_control(
input clk,
input reset,
input frame_en, // need this so the paddle can move per frame rather than per clock

//buttons which will be connected to the fPGA
input btn_up, // up will decrease player_y
input btn_down, // down will increase player_y
input btn_left, //left will decrease player_x
input btn_right, // right will increase player_x

// position storing of my paddle similar to pixel storing but for the paddle
output reg [9:0] player_x, 
output reg [9:0] player_y
    );
// paddle size will be 16 x 80 based off normal pong paddle sizes slightly larger width
    
// utilize the counter concept from lab 11 but inc or dec when button is pressed
// also usees posedge clk to store position of the paddle
always @(posedge clk) begin
if (reset)
    player_x <= 40; // Starting position not too far over right or leftward
else if (frame_en) begin // I want it to move once per frame
    if(btn_left && player_x >= 4) //ensuring it stays on the screen 4 pixels per frame seems like a reasonable speed
        player_x <= player_x - 4;
    else if (btn_right && player_x <= 300) //limits paddle to left half of the screen paddle will be 16 pixels and halfway 
        player_x <= player_x +4;           //is 320 so I want max position to be about 304
    end
end

// utilizes the same concept for horizontal movement but decrease when up because y increases downward
always @(posedge clk) begin
if(reset)
    player_y <= 200; // starts the paddle at the center vertically
else if (frame_en) begin
    if (btn_up && player_y >= 4) // this will prevent the paddle from moving off the screen at the top
        player_y <= player_y - 4;
    else if (btn_down && player_y <= 396) // screen is 480 pixels tall I will have the paddle be about 80 pixels tall
        player_y <= player_y + 4; // this will limit the MAX position to be at 400
    end
end

endmodule
