`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 02:23:36 PM
// Design Name: 
// Module Name: ball_control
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


module ball_control(
input clk,
input reset,
input frame_en, // ball will move per frame like the paddles

//the positions of the paddles are needed to determine if they coolid
input [9:0] player_x,
input [9:0] player_y,
input [9:0] opponent_x,
input [9:0] opponent_y,

//need to store the position of my ball this is like the paddles
output reg [9:0] ball_x,
output reg [9:0] ball_y
    );

// using parameters similar to my FSM labs to make the directions easier to understand
parameter LEFT = 1'b0;
parameter RIGHT = 1'b1;
parameter UP = 1'b0;
parameter DOWN = 1'b1;

// I'm going to be honest I needed ChatGPT's help with this bit, the ball will be 12 x 12 and the direction must be stored
reg x_dir; //0 is left 1 is right
reg y_dir; //0 is up 1 is down

// utilizes same counter concept as the paddles but the ball moves based off its own direction
always @(posedge clk) begin
    if (reset) begin
        ball_x <= 314; // center horizontal (640-12)/2
        ball_y <= 234; // center vertical (480-12)/2
        x_dir <= RIGHT; // initially moves to the right
        y_dir <= UP; // initially moves upward
    end

    //Also used AI for this section up until frame_en I coulnd't figure out what wasn't working and adding this helped

    // if either paddle misses the ball it will reach one of the horizontal boundaries
    // using OR because it could reach either side of the screen
    // this will reset the ball to the center without resetting the paddles
    else if (frame_en && ((x_dir == LEFT && ball_x < 5) ||
                          (x_dir == RIGHT && ball_x > 623))) begin
        ball_x <= 314;
        ball_y <= 234;
        x_dir <= RIGHT;
        y_dir <= UP;
    end

    else if (frame_en) begin
     if (y_dir == UP) begin // moving upward, this movement is similar to the paddle but boundaries change direction
        if (ball_y <= 4) begin
            ball_y <= 0; // this prevents the ball from moving off the top
            y_dir <= DOWN; // this changes the direction once it hits the top
        end
        else
            ball_y <= ball_y - 4;
        end
      else begin
        if (ball_y >= 464) begin
            ball_y <= 468; // accounts for the height of the ball
            y_dir <= UP; // changes direction when it hits the bottom
        end
        else
            ball_y <= ball_y + 4;
        end
     
     //the section below heavily utilized AI, I couldn't figure it out by myself
     //I do understand how it works I just couldn't figure out how to get it to this point
     
     // the horizontal movement is the same concept as the vertical 
     // but it will be 5 pixels so it moves slightly faster horizontally
        if (x_dir == LEFT) begin
         // need to check if the ball is close enough to hit my paddle
         // accounting for the width of the paddle and the movement of 5 pixels
         if (ball_x <= player_x + 16 + 5 &&
             ball_x + 12 > player_x &&
             ball_y + 12 > player_y &&
             ball_y < player_y + 80) begin

             ball_x <= player_x + 16; // places the ball next to my paddle
             x_dir <= RIGHT; // changes direction when the ball collides with my paddle
         end
         else if (ball_x >= 5)
             ball_x <= ball_x - 5; // continues moving left if there is no collision
     end
     else begin // ball is moving to the right
         // using the same collision concept but accounting for the opposite side of the paddle
         if (ball_x + 12 + 5 >= opponent_x &&
             ball_x < opponent_x + 16 &&
             ball_y + 12 > opponent_y &&
             ball_y < opponent_y + 80) begin

             ball_x <= opponent_x - 12; // places the ball to the left of the opponents paddle
             x_dir <= LEFT; // changes direction when it collides with the opponent
         end
         else if (ball_x <= 623)
             ball_x <= ball_x + 5; // continues moving right if there is no collision
     end
          end //frame_en
        end //always
     

endmodule
