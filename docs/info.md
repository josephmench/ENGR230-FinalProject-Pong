<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

My project is a version of Pong designed using Verilog. The VGA controller uses a 25 MHz clock to generate a 640 x 480 display.

The player can move their paddle up, down, left, and right while the opponent automatically follows the position of the ball. The ball bounces off the paddles and the top and bottom boundaries of the screen. If the ball goes past either paddle, it returns to its starting position.

The positions of the paddles and ball are updated once per frame rather than every clock cycle. The pixel generator determines the colors of the objects, background, and my initials.

## How to test

Connect a VGA monitor and configure the clock to 25 MHz. Reset the game and use the following inputs to control the player paddle:

- ui_in[0]: Up
- ui_in[1]: Down
- ui_in[2]: Left
- ui_in[3]: Right

The opponent and ball should move automatically.

I also included individual Verilog testbenches that were used to simulate my design in Vivado.

## External hardware

Planned hardware for testing:

- Tiny Tapeout FPGA and development board
- VGA PMOD
- VGA monitor and cable
- Switches or buttons for player movement
