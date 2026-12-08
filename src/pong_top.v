`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 06:08:03 PM
// Design Name: 
// Module Name: pong_top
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


module pong_top(
// clock and reset for my game
    input clk,
    input reset,

// buttons to control my player paddle
    input btn_up,
    input btn_down,
    input btn_left,
    input btn_right,

// synchronization outputs for my VGA display
    output hsync,
    output vsync,

// RGB color outputs for my VGA display
    output [1:0] red,
    output [1:0] green,
    output [1:0] blue
    );
    
// wires from my VGA control (U1)
    wire [9:0] x;
    wire [9:0] y;
    wire video_on;
    wire frame_en;

// wires from my player control (U2)
    wire [9:0] player_x;
    wire [9:0] player_y;

// wires from my opponent control (U3)
    wire [9:0] opponent_x;
    wire [9:0] opponent_y;

// wires from my ball control (U4)
    wire [9:0] ball_x;
    wire [9:0] ball_y;

// wire from my initials display (U5)
    wire initials_on;
    
// U1 generates my pixel coordinates, synchronization, and enable signals
        vga_control U1 (
            .clk(clk),
            .reset(reset),
            .hsync(hsync),
            .vsync(vsync),
            .x(x),
            .y(y),
            .video_on(video_on),
            .frame_en(frame_en)
        );
        
// U2 controls the position of my player paddle based on button inputs
        player_control U2 (
            .clk(clk),
            .reset(reset),
            .frame_en(frame_en),
            .btn_up(btn_up),
            .btn_down(btn_down),
            .btn_left(btn_left),
            .btn_right(btn_right),
            .player_x(player_x),
            .player_y(player_y)
        );
    
// U3 controls my opponent paddle based on the position of the ball
        opponent_control U3 (
            .clk(clk),
            .reset(reset),
            .frame_en(frame_en),
            .ball_y(ball_y),
            .opponent_x(opponent_x),
            .opponent_y(opponent_y)
        );
    
// U4 controls the movement of my ball and checks for collisions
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
    
// U5 determines whether the current pixel is part of my initials
        initials_display U5 (
            .x(x),
            .y(y),
            .initials_on(initials_on)
        );
    
// U6 uses the positions of my objects to determine the RGB outputs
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
    
endmodule
