`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 06:03:44 PM
// Design Name: 
// Module Name: pixel_generator_tb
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


module pixel_generator_tb();
// inputs to my module that I control
reg [9:0] x;
reg [9:0] y;
reg video_on;

reg [9:0] player_x;
reg [9:0] player_y;

reg [9:0] opponent_x;
reg [9:0] opponent_y;

reg [9:0] ball_x;
reg [9:0] ball_y;

reg initials_on;

// RGB outputs that I need to verify
wire [1:0] red;
wire [1:0] green;
wire [1:0] blue;

pixel_generator U6 (
    .x(x),
    .y(y),
    .video_on(video_on),
    .player_x(player_x),
    .player_y(player_y),
    .opponent_x(opponent_x),
    .opponent_y(opponent_y),
    .ball_x(ball_x),
    .ball_y(ball_y),
    .initials_on(initials_on),
    .red(red),
    .green(green),
    .blue(blue)
);
initial begin
    // starting positions of my paddles and ball
    player_x = 40;
    player_y = 200;
    opponent_x = 584;
    opponent_y = 200;
    ball_x = 314;
    ball_y = 234;

    // testing a background pixel
    video_on = 1;
    initials_on = 0;
    x = 100;
    y = 100;
    #40;

    // testing my player paddle, should be light blue
    x = 45;
    y = 230;
    #40;

    // testing my opponent paddle, should be green
    x = 590;
    y = 230;
    #40;

    // testing my ball, should be white
    // ball should also take priority over the center line
    x = 320;
    y = 240;
    #40;

    // testing my center line, should be gray
    x = 320;
    y = 100;
    #40;

    // testing my initials, should be white
    initials_on = 1;
    x = 27;
    y = 20;
    #40;

    // testing that blanking takes priority over my initials
    video_on = 0;
    #40;

    // testing a pixel outside of the visible area
    initials_on = 0;
    x = 700;
    y = 200;
    #40;

    // testing the boundary of my player paddle
    video_on = 1;
    x = 55;
    y = 279;
    #40;

    // testing directly outside the boundary
    x = 56;
    y = 279;
    #40;

    // testing that my paddle is drawn at its new position
    player_x = 80;
    player_y = 100;
    x = 85;
    y = 120;
    #40;

    // testing that my paddle is no longer at its old position
    x = 45;
    y = 230;
    #40;

    $finish;
end


endmodule
