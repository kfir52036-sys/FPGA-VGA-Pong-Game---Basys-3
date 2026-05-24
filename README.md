# FPGA VGA Pong Game - Basys 3

An interactive Hardware-based Pong game implemented on a **Xilinx Artix-7 FPGA (Basys 3 board)** using **Verilog HDL**. 

This project demonstrates digital system design, VGA timing control, and hardware resource optimization without utilizing any external microprocessors or software layers.

## Features
* **640x480 @ 60Hz VGA Controller:** Custom timing module (`VGA_Timing`) built from scratch to generate precise Hsync, Vsync, and Video-On signals.
* **Dynamic Hardware Entities:** Custom logical blocks rendering a player paddle and an automated bounding ball.
* **Real-time Input Processing:** Synchronization of external push-buttons (`btnU`/`btnD`) to control paddle movement at 60 FPS.
* **Dynamic Collision Detection:** Built-in hardware boundaries handling ball-to-wall bounces and paddle hit/miss detection (ball resets on miss).

## Hardware Resource Utilization (Post-Synthesis)
As compiled and optimized by Vivado, the entire game engine is highly efficient, utilizing less than 1% of the FPGA fabric:
* **Slice LUTs:** 91 / 20,800 (< 1%)
* **Slice Registers (FFs):** 54 / 41,600 (< 1%)
* **MMCM/Clock Wizards:** 1 / 5 (Generating the 25MHz pixel clock from a 100MHz master oscillator)

## Project Structure
* `/sources`: Verilog hardware design modules (`VGA_Top.v`, `VGA_Timing.v`).
* `/constraints`: Physical pin mapping file (`Basys3_VGA.xdc`).
* `/simulation`: Testbench module (`TB_VGA.v`) used to validate signal waveforms.
