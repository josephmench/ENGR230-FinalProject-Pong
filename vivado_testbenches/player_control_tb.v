`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 11:59:48 AM
// Design Name: 
// Module Name: player_control_tb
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


module player_control_tb();

//inputs to my module that I control
reg clk;
reg reset;
reg frame_en;
reg btn_up;
reg btn_down;
reg btn_left;
reg btn_right;

//outputs I need to test which verify the movement of the paddle
wire [9:0] player_x;
wire [9:0] player_y;

//instantiating the player control module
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

initial begin
    clk = 0;
    reset = 0;
    frame_en = 0;
    btn_up = 0;
    btn_down = 0;
    btn_left = 0;
    btn_right = 0;
    #25;

    reset = 1; // testing if the paddle goes to the starting position of x = 40 and y = 200
    #80;

    reset = 0; // allows my paddle to begin moving
    #40;

    btn_left = 1; // testing to make sure the paddle wont move when frame_en is low
    #80;

    frame_en = 1; // enabling for one clock period so x should decrease by 4 to 36
    #40;

    frame_en = 0;
    btn_left = 0;
    #40;

    btn_right = 1; // testing movement to the right should bring x back to 40
    frame_en = 1;
    #40;

    frame_en = 0;
    btn_right = 0;
    #40;

    btn_up = 1; // testing upward movement which should decrease y to 196
    frame_en = 1;
    #40;

    frame_en = 0;
    btn_up = 0;
    #40;

    btn_down = 1; // testing downward movement which should bring y back to 200
    frame_en = 1;
    #40;

    frame_en = 0;
    btn_down = 0;
    #80; // verifying that the paddle stays in the same position when nothing is pressed
    
    // boundary testing
    btn_left = 1; // testing if the paddle stops at the left edge
    btn_up = 1; // also testing if it stops at the top of the screen
    frame_en = 1;
    #2400; // allowing enough clock cycles to reach both boundaries

    frame_en = 0;
    btn_left = 0;
    btn_up = 0;
    #80;

    btn_right = 1; // testing if the paddle stops at x = 304
    btn_down = 1; // also testing if it stops at y = 400
    frame_en = 1;
    #4400; // allowing enough clock cycles to reach both maximum positions

    frame_en = 0;
    btn_right = 0;
    btn_down = 0;
    #80;
    
    btn_left = 1; // testing if the paddle stops at x = 0
    btn_up = 1; // testing if the paddle stops at y = 0
    frame_en = 1;
    #2400;
    
    frame_en = 0;
    btn_left = 0;
    btn_up = 0;
    #80;
    
    reset = 1; // testing if reset brings my paddle back to x = 40 and y = 200
    #80;

    reset = 0;
    #80; // verifying the paddle stays at its starting position
    
    $finish;
end //testing works as expected for all cases checked.

// clock generator from LE11 however I need a 20 ns delay because of the 25 MHz clock
always begin
    #20;
    clk = ~clk;
end

endmodule
