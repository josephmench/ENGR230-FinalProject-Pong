`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 02:57:17 PM
// Design Name: 
// Module Name: ball_control_tb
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


module ball_control_tb();

//inputs to my module that I control
reg clk;
reg reset;
reg frame_en;
reg [9:0] player_x;
reg [9:0] player_y;
reg [9:0] opponent_x;
reg [9:0] opponent_y;

//outputs - I need to verify the movement of the ball
wire [9:0] ball_x;
wire [9:0] ball_y;

//instantiating my ball control module
ball_control U4 (
    .clk(clk),
    .reset(reset),
    .frame_en(frame_en),
    .player_x(player_x),
    .player_y(player_y),
    .opponent_x(opponent_x),
    .opponent_y(opponent_y),
    .ball_x(ball_x),
    .ball_y(ball_y)
    );
  
// I used AI for assistance with determining the paddle positions
// and calculating the delays needed to test collisions and missed balls.
// I utilized the same test bench structure as my previous labs.
initial begin
        clk = 0;
        reset = 0;
        frame_en = 0;
        player_x = 40;
        player_y = 200;
        opponent_x = 584;
        opponent_y = 200;
        #25;
    
        reset = 1; // testing if the ball starts at the center of the screen
        #80;
    
        reset = 0; // allows the ball to begin moving when enabled
        #40;
        
        frame_en = 1; // testing movement for one frame x should be 319 and y should be 230
        #40;

        frame_en = 0; // verifying that the ball stops moving when not enabled
        #80;
        
        opponent_y = 0; // moving the opponent to the top so the ball will collide with it
        player_y = 350; // positioning my paddle where the ball will return
        frame_en = 1;
        #2040; // allowing enough time for the ball to collide with the opponent
 
        frame_en = 0; // ball should now be moving to the left
        #80;
 
        frame_en = 1;
        #4160; // allowing the ball to bounce off the top and collide with my paddle
 
        frame_en = 0; // ball should now be moving to the right again
        #80;
        
        frame_en = 1; // testing if the ball bounces off the bottom of the screen
        #840;

        frame_en = 0;
        #80;
        
        // testing if the opponent misses the ball and it returns to the center
        opponent_y = 400; // moving the opponent out of the path of the ball
        frame_en = 1;
        #3760;

        frame_en = 0; // ball should be back at x = 314 and y = 234
        #80;

        // testing if my paddle misses the ball
        opponent_y = 0; // allows the ball to collide with the opponent
        player_y = 0; // moving my paddle out of the path of the returning ball
        frame_en = 1;
        #6680;

        frame_en = 0; // ball should return to the center again
        #80;

        frame_en = 1; // allowing the ball to move away from the center
        #120;

        frame_en = 0;
        #80;

        reset = 1; // testing if reset brings the ball back to its starting position
        #80;

        reset = 0;
        #80;

        $finish;   
    end
    
// clock generator from LE11 adjusted for the 25 MHz clock
    always begin
        #20;
        clk = ~clk;
    end

endmodule
