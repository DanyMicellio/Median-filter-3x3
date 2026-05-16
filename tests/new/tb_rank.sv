`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.03.2026 17:53:22
// Design Name: 
// Module Name: tb_rank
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


module tb_rank();
    logic clk;
    logic [3:0] rank_in [0:8];
    logic [8:0] rank_out;
    localparam CLK_PERIOD = 10;
    rank DUT_6
    (
        .clk(clk),
        .rank_in(rank_in),
        .rank_out(rank_out)
    );


initial 
    begin
    clk = 0;
    forever #(CLK_PERIOD/2) clk = ~clk;
    end

initial 
    begin
    
        // пример из ТЗ
        rank_in[0] = 4'd0;
        rank_in[1] = 4'd3;
        rank_in[2] = 4'd8;
        rank_in[3] = 4'd1;
        rank_in[4] = 4'd5;
        rank_in[5] = 4'd2;
        rank_in[6] = 4'd6;
        rank_in[7] = 4'd7;
        rank_in[8] = 4'd4;
        #1;
        repeat(2) @(posedge clk);
        if (rank_out != 9'b100_000_000) $display("Ошибка!");
        else $display("Тестбенч пройден");
        //$finish;
    
    end
endmodule
