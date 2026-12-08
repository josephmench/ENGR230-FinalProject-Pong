`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/06/2026 11:16:27 AM
// Design Name: 
// Module Name: vga_control_tb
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


module vga_control_tb();

// inputs that my test bench controlls
reg clk;
reg reset;

// outputs from my design source that I want to observe and verify
wire hsync;
wire vsync;
wire [9:0] x;
wire [9:0] y;
wire video_on;
wire frame_en;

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

initial begin
    clk = 0;
    reset = 0;
    
    #25;
    reset = 1; //testing to see if the counters reset
    
    #80;
    reset = 0; // begins the  counting
    
    //allow enough time to pass to verify an entire frame
    #20000000; 
    $finish;
end

// clock generator from LE11 however I need a 20 ns delay because of the 25 MHz clock
always begin
    #20;
    clk = ~clk;
end

//verified everything works correctly via simulation!
endmodule
