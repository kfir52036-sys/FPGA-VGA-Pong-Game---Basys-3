module VGA_Timing(
  input wire clk_25MHz,
  input wire rst,
  output reg hsync,
  output reg vsync,
  output reg [9:0] pixel_x,
  output reg [9:0] pixel_y,
  output wire video_on);
  
  reg [9:0] h_count;
  reg [9:0] v_count;
  
  always @ (posedge clk_25MHz or posedge rst) begin
    if (rst) begin
      h_count <= 0;  
    end
    else begin
      if(h_count==799) begin
        h_count <= 0;
      end
      else begin
        h_count <= h_count + 1;
      end
    end
  end
  
  always @ (posedge clk_25MHz or posedge rst) begin
    if (rst) begin
      v_count <= 0;  
    end
    else begin
      if(h_count==799) begin
        if(v_count==524) begin
          v_count <= 0;
        end
      end
      else begin
        v_count <= v_count + 1;
      end
    end
  end
  
  always @(posedge clk_25MHz) begin
    hsync <= (h_count >= 656 && h_count <= 751) ? 1'b0 : 1'b1;
  end
  
  always @(posedge clk_25MHz) begin
    vsync <= (v_count >= 490 && v_count <= 491) ? 1'b0 : 1'b1;
  end
  
  assign video_on = (h_count < 640 && v_count < 480);
  
  always @(posedge clk_25MHz) begin
    pixel_x <= h_count;
    pixel_y <= v_count;
  end  
endmodule
