`timescale 1ns / 1ps

module TB_VGA();
  reg clk_100MHz;
  wire hsync;
  wire vsync;
  wire [3:0] vgaRed;
  wire [3:0] vgaGreen;
  wire [3:0] vgaBlue;
  
  
  VGA_Top uut (
    .clk_100MHz(clk_100MHz),
    .hsync(hsync),
    .vsync(vsync),
    .vgaRed(vgaRed),
    .vgaGreen(vgaGreen),
    .vgaBlue(vgaBlue));
    
    initial begin
      clk_100MHz = 0;
      forever #5 clk_100MHz =~ clk_100MHz;
    end
    
    
    initial begin
      #500000;
      $finish;
    end
endmodule
