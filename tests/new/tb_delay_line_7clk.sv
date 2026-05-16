`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.03.2026 19:29:54
// Design Name: 
// Module Name: tb_delay_line_7clk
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


module tb_delay_line_7clk;

logic clk;
logic [7:0] data_in;
logic [7:0] data_out;

localparam CLK_PERIOD = 10;

delay_line_7clk #(8) DUT_8 
(
    .clk(clk),
    .data_in(data_in),
    .data_out(data_out)
);

initial 
    begin
        clk = 0;
        forever #(CLK_PERIOD/2) clk = ~clk;
    end

initial 
    begin
    
        data_in = 0;
    
        @(posedge clk) data_in = 8'd10;
        @(posedge clk) data_in = 8'd20;
        @(posedge clk) data_in = 8'd30;
        @(posedge clk) data_in = 8'd40;
        @(posedge clk) data_in = 8'd50;
        @(posedge clk) data_in = 8'd60;
        @(posedge clk) data_in = 8'd70;
        @(posedge clk) data_in = 8'd80;
        @(posedge clk) data_in = 8'd90;
    
        repeat(30) @(posedge clk);
    
        $finish;
    
    end

endmodule
