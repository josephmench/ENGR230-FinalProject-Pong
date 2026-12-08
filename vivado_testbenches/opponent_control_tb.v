`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 02:04:01 PM
// Design Name: 
// Module Name: opponent_control_tb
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


module opponent_control_tb();

//inputs to control data on the test bench
reg clk;
reg reset;
reg frame_en;
reg [9:0] ball_y;

//outputs I need to verify are correct with the paddle movement
wire [9:0] opponent_x;
wire [9:0] opponent_y;

//instantiating my opponent control module
opponent_control U3 (
    .clk(clk),
    .reset(reset),
    .frame_en(frame_en),
    .ball_y(ball_y),
    .opponent_x(opponent_x),
    .opponent_y(opponent_y)
);

initial begin
    clk = 0;
    reset = 0;
    frame_en = 0;
    ball_y = 234; // starting the ball at the center of the screen
    #25;

    reset = 1; // testing if the opponent starts at x = 584 and y = 200
    #80;

    reset = 0; // allows the opponent to begin moving
    #40;
    
    ball_y = 100; // ball is above the paddle but frame_en is low so it shouldnt move
    #80;

    frame_en = 1; // testing upward movement opponent_y should decrease to 197
    #40;

    frame_en = 0;
    #40;

    ball_y = 350; // ball is below the paddle so opponent_y should increase back to 200
    frame_en = 1;
    #40;

    frame_en = 0;
    #40;

    ball_y = 234; // centers of the ball and paddle are aligned so it shouldnt move
    frame_en = 1;
    #80;

    ball_y = 236; // testing the 3 pixel tolerance since the centers are 2 pixels apart
    #80;

    frame_en = 0;
    #40;
    
    // boundary testing similar to my player control test bench
    ball_y = 0; // testing if the opponent stops at the top of the screen
    frame_en = 1;
    #3000;
  
    frame_en = 0;
    #80;
  
    ball_y = 468; // testing if the opponent stops at the bottom of the screen
    frame_en = 1;
    #6000;
  
    frame_en = 0;
    #80;
  
    reset = 1; // testing if reset brings the opponent back to its starting position
    #80;
  
    reset = 0;
    #80;
    
    $finish;
end
// each scenario works as expected to be

// clock generator from my previous test benches for the 25 MHz clock
always begin
    #20;
    clk = ~clk;
end

endmodule
