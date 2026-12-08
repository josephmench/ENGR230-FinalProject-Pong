`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 01:41:21 PM
// Design Name: 
// Module Name: opponent_control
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


module opponent_control(
input clk,
input reset,
input frame_en, // opponent paddle moves once per frame

input [9:0] ball_y, // the opponent will move its position based off of the vertical position of the ball

//stores the position of the opponents paddle, this is similar to the player control
output [9:0] opponent_x, //not a reg since it remains constant, I won't have it move in the x direction
output reg [9:0] opponent_y // if the ball is above the paddle, decrease Y and vice-versa, if alligned, remain in position
    );
    //x remains constant this is the same difference as the players starting to the wall but on the opposite side
    assign opponent_x = 584; 
    
    //ball will be 12 pixels tall therefore ball center will equal ball_y + 6 and paddle center is opponent_y + 40
    
    // counter is same as my player control but using the ball instead of the buttons
    always @(posedge clk) begin
        if (reset)
            opponent_y <= 200;
        else if (frame_en) begin
        if (ball_y + 6 > opponent_y + 40 + 3) begin //accounting for midpoint difference plus its movement of 3 pixels per frame
        //I chose 3 because having the pong paddles being the same speed makes it much more difficult to win I asked for chats
        //opinion and it said I should account for the movement speed in the midpoint comparison
        if (opponent_y <= 397)
            opponent_y <= opponent_y +3;
        else
            opponent_y <= 400; // accounts for the display boundaries limiting the paddle to the bottom of the screen
        end
        else if (ball_y + 6 + 3 < opponent_y + 40) begin //same as above but for the top
        if (opponent_y >= 3)
            opponent_y <= opponent_y - 3;
            else
            opponent_y <= 0; // accounts for the display boundaries limiting the paddle to the top of the screen
            //if the centers are within 3 pixels of one another neither condition happens and they will remain in their position
        end
        end
        end
        
endmodule
