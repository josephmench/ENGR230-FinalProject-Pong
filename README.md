![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg) ![](../../workflows/test/badge.svg) ![](../../workflows/fpga/badge.svg)

# ENGR 230 Final Project - VGA Pong

**Joseph Mench**  
University of St. Thomas - Digital Design

## Project Description

For my final project, I decided to design a version of Pong using Verilog and VGA. My design allows the player to move their paddle in four directions while an automatic opponent follows the position of the ball. The ball bounces off the paddles and the top and bottom boundaries of the screen. I also included my initials in the upper left corner of the display.

## Design Modules

- **U1 - VGA Control:** Generates pixel coordinates, synchronization signals, and frame enable.
- **U2 - Player Control:** Controls the position of the player paddle.
- **U3 - Opponent Control:** Automatically moves the opponent paddle based on the position of the ball.
- **U4 - Ball Control:** Controls ball movement, direction, and collisions.
- **U5 - Initials Display:** Determines which pixels are part of my initials.
- **U6 - Pixel Generator:** Determines the RGB values of each pixel.
- **U7 - Pong Top:** Connects all of my design modules.

## Hardware

My design uses a 25 MHz clock and a 640 x 480 VGA display. I adapted my design to the Tiny Tapeout interface to allow for implementation on the Tiny Tapeout FPGA.

## Player Controls

| Input | Direction |
|---|---|
| ui_in[0] | Up |
| ui_in[1] | Down |
| ui_in[2] | Left |
| ui_in[3] | Right |

## Testing

I used Vivado to simulate each individual module and the complete design. My Verilog testbenches can be found in the [vivado_testbenches](vivado_testbenches/) folder.

I also used the Tiny Tapeout cocotb template to test my design's hardware interface. The automated simulation tests and FPGA build completed successfully. Physical hardware testing is still pending.

## AI Assistance

Throughout this project, I used ChatGPT as a learning and guidance tool to help me better understand how to implement my Pong design. I worked through each module individually, asking questions about the logic, reviewing suggested code, and connecting what I was learning to concepts from previous labs and lectures.

I also used ChatGPT to assist with developing testbenches, understanding simulation results, and adapting my design to Tiny Tapeout. My goal was to understand how each component worked and how the individual modules communicated with one another.

## Resources

- [Tiny Tapeout](https://tinytapeout.com/)
- [Tiny Tapeout Verilog Template](https://github.com/TinyTapeout/ttihp-verilog-template)
- [Tiny Tapeout VGA Pinout](https://tinytapeout.com/specs/pinouts/#vga-output)
- [Project Documentation](docs/info.md)
