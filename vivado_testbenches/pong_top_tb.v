`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/07/2026 06:12:26 PM
// Design Name: 
// Module Name: pong_top_tb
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


module pong_top_tb();


    // inputs to my module that I control
    reg clk;
    reg reset;
    reg btn_up;
    reg btn_down;
    reg btn_left;
    reg btn_right;

    // outputs for my VGA display
    wire hsync;
    wire vsync;
    wire [1:0] red;
    wire [1:0] green;
    wire [1:0] blue;

    // instantiate my top level module
    pong_top U7 (
        .clk(clk),
        .reset(reset),
        .btn_up(btn_up),
        .btn_down(btn_down),
        .btn_left(btn_left),
        .btn_right(btn_right),
        .hsync(hsync),
        .vsync(vsync),
        .red(red),
        .green(green),
        .blue(blue)
    );

    // generating my 25 MHz clock
    always begin
        #20;
        clk = ~clk;
    end

    initial begin
        // initializing my inputs
        clk = 0;
        reset = 0;
        btn_up = 0;
        btn_down = 0;
        btn_left = 0;
        btn_right = 0;
        #25;

        // resetting my game to its starting positions
        reset = 1;
        #80;

        reset = 0;
        #40;

        // testing automatic movement of my ball and opponent
        // one frame takes 16.8 ms
        #17000000;

        // testing movement of my player to the right
        btn_right = 1;
        #17000000;

        btn_right = 0;

        // testing movement of my player down
        btn_down = 1;
        #17000000;

        btn_down = 0;

        // testing movement of my player to the left
        btn_left = 1;
        #17000000;

        btn_left = 0;

        // testing movement of my player up
        btn_up = 1;
        #17000000;

        btn_up = 0;

        // verifying that my player stops moving without button inputs
        // ball and opponent should continue moving
        #17000000;

        // verifying that reset returns everything to its starting position
        reset = 1;
        #80;

        reset = 0;
        #80;

        $finish;
    end

endmodule
