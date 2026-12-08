/*
 * Copyright (c) 2024 Joseph Mench
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_josephmench_pong (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);
    // wires for my VGA outputs from pong_top
    wire hsync;
    wire vsync;
    wire [1:0] red;
    wire [1:0] green;
    wire [1:0] blue;

    // connecting my Pong game to the Tiny Tapeout interface
    pong_top U7 (
        .clk(clk),
        .reset(~rst_n),
        .btn_up(ui_in[0]),
        .btn_down(ui_in[1]),
        .btn_left(ui_in[2]),
        .btn_right(ui_in[3]),
        .hsync(hsync),
        .vsync(vsync),
        .red(red),
        .green(green),
        .blue(blue)
    );
    
    // connecting my VGA outputs according to the Tiny Tapeout VGA pinout
    assign uo_out[0] = red[1];
    assign uo_out[1] = green[1];
    assign uo_out[2] = blue[1];
    assign uo_out[3] = vsync;
    assign uo_out[4] = red[0];
    assign uo_out[5] = green[0];
    assign uo_out[6] = blue[0];
    assign uo_out[7] = hsync;

    // bidirectional pins are not being used in my design
    assign uio_out = 8'b00000000;
    assign uio_oe = 8'b00000000;

    // unused inputs to prevent warnings
    wire _unused = &{ena, ui_in[7:4], uio_in, 1'b0};

endmodule
