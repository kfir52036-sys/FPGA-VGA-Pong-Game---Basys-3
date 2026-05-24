module VGA_Top(
  input wire clk_100MHz,
  input wire btnU,
  input wire btnD,
  output wire hsync,
  output wire vsync,
  output wire [3:0] vgaRed,
  output wire [3:0] vgaGreen,
  output wire [3:0] vgaBlue);
  
  wire clk_25MHz;
  wire locked;
  wire rst;
  wire video_on;
  wire [9:0] x;
  wire [9:0] y;
  wire paddle_on;
  wire ball_on;
  
  reg [9:0] paddle_y = 200;
  reg [9:0] ball_x = 320;
  reg [9:0] ball_y = 240;
  reg ball_dir_x = 1'b1;
  reg ball_dir_y = 1'b1;
  reg [3:0] r_red;
  reg [3:0] r_green;
  reg [3:0] r_blue;
  
  assign rst = ~locked;
  assign paddle_on = (x >= 50) && (x < 60) && (y >= paddle_y) && (y < paddle_y + 80);
  assign ball_on = (x >= ball_x) && (x < ball_x + 8) && (y >= ball_y) && (y < ball_y + 8);
  
  clk_wiz_0 clock_gen_inst(
    .clk_in1(clk_100MHz),
    .clk_out1(clk_25MHz),
    .locked(locked));
    
  VGA_Timing timing_inst(
  .clk_25MHz(clk_25MHz),
  .rst(rst),
  .hsync(hsync),
  .vsync(vsync),
  .pixel_x(x),
  .pixel_y(y),
  .video_on(video_on));
  
  always @(*) begin
    if (!video_on) begin
      r_red   = 4'b0000;
      r_green = 4'b0000;
      r_blue  = 4'b0000; 
    end
    else if (paddle_on || ball_on) begin 
      r_red   = 4'b1111; 
      r_green = 4'b1111;
      r_blue  = 4'b1111;
    end
    else begin
      if (x < 320) begin
        r_red   = 4'b1111; 
        r_green = 4'b0000;
        r_blue  = 4'b0000;
      end
      
      else begin
        r_red   = 4'b0000;
        r_green = 4'b0000;
        r_blue  = 4'b1111;     
      end
    end
  end
  
  always @(posedge vsync) begin
    if(btnU && paddle_y > 10) begin
      paddle_y <= paddle_y -4;
    end 
    else if (btnD && paddle_y < 390) begin
      paddle_y <= paddle_y + 4;
    end
    
    if(ball_x >= 620) 
      ball_dir_x <= 1'b0;
    else if ((ball_x >= 50 && ball_x <= 60) && (ball_y + 8 >= paddle_y && ball_y <= paddle_y + 80))
      ball_dir_x <= 1'b1;
    else if (ball_x <=5) begin
      ball_x <= 320;         
      ball_y <= 240;
      ball_dir_x <= 1'b1;
    end 
    
    if (ball_y >= 470)
      ball_dir_y <= 1'b0;
    else if (ball_y <= 5)
      ball_dir_y <= 1'b1;
      
    if(ball_dir_x==1'b1)
      ball_x <= ball_x + 3;
    else if (ball_dir_x==1'b0)
      ball_x <= ball_x - 3;
   
    if(ball_dir_y==1'b1)
      ball_y <= ball_y + 3;
    else if (ball_dir_y==1'b0)
      ball_y <= ball_y - 3; 
    
    
  end
  assign vgaRed   = r_red;
  assign vgaGreen = r_green;
  assign vgaBlue  = r_blue;
endmodule
