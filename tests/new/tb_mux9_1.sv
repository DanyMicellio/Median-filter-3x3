`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.03.2026 20:04:17
// Design Name: 
// Module Name: tb_mux9_1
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


module tb_mux9_1();
logic clk;
localparam N_BITS = 8; 
localparam WIN_SIZE = 9;
logic [N_BITS-1:0] pixels [0:WIN_SIZE - 1];
logic [3:0] sel;
logic [N_BITS-1:0] median_pixel;

localparam CLK_PERIOD = 10;

mux9_1 DUT_10 (
    .clk(clk),
    .pixels(pixels),
    .sel(sel),
    .median_pixel(median_pixel)
);

initial 
    begin
        clk = 0;
        forever #(CLK_PERIOD/2) clk = ~clk;
    end

initial 
    begin
    
        pixels[0] = 8'd10;
        pixels[1] = 8'd20;
        pixels[2] = 8'd30;
        pixels[3] = 8'd40;
        pixels[4] = 8'd50;
        pixels[5] = 8'd60;
        pixels[6] = 8'd70;
        pixels[7] = 8'd80;
        pixels[8] = 8'd90;
    
        sel = 0; @(posedge clk);
        sel = 4; @(posedge clk);
        sel = 8; @(posedge clk);
        sel = 2; @(posedge clk);
        sel = 7; @(posedge clk);
    
        repeat(5) @(posedge clk);
        $finish;
    end
endmodule
