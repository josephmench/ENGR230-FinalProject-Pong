# SPDX-FileCopyrightText: © 2024 Tiny Tapeout
# SPDX-License-Identifier: Apache-2.0

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles, FallingEdge


@cocotb.test()
async def test_project(dut):
    dut._log.info("Start")

    # Set my clock period to 40 ns (25 MHz)
    clock = Clock(dut.clk, 40, unit="ns")
    cocotb.start_soon(clock.start())

    # Reset my Pong game
    dut._log.info("Reset")
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 10)
    await FallingEdge(dut.clk)

    # Verify starting pixel is black and sync signals are high
    assert dut.uo_out.value == 0b10001000

    # Verify unused bidirectional outputs are disabled
    assert dut.uio_oe.value == 0
    assert dut.uio_out.value == 0

    dut.rst_n.value = 1

    # Testing horizontal synchronization pulse at x = 656
    await ClockCycles(dut.clk, 656)
    await FallingEdge(dut.clk)
    assert dut.uo_out.value == 0b00001000

    # Testing the end of the synchronization pulse at x = 752
    await ClockCycles(dut.clk, 96)
    await FallingEdge(dut.clk)
    assert dut.uo_out.value == 0b10001000

    # Testing my initials at x = 26 and y = 10
    await ClockCycles(dut.clk, 7274)
    await FallingEdge(dut.clk)
    assert dut.uo_out.value == 0b11111111

    # Testing a pixel directly outside of my J
    await ClockCycles(dut.clk, 4)
    await FallingEdge(dut.clk)
    assert dut.uo_out.value == 0b10001000

    dut._log.info("Pong interface tests passed")
