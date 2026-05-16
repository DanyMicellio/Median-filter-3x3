`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.03.2026 18:44:21
// Design Name: 
// Module Name: tb_rank_encoder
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


module tb_rank_encoder();

logic clk;
logic [8:0] rank_in;
logic [3:0] encoded_out;
localparam CLK_PERIOD = 10;

initial 
    begin
        clk = 0;
        forever #(CLK_PERIOD/2) clk = ~clk;
    end

rank_encoder DUT_7 
(
    .clk(clk),
    .rank_in(rank_in),
    .encoded_out(encoded_out)
);

initial 
    begin
        @(posedge clk);
        rank_in = 9'b000000001; 
//        repeat(2)@(posedge clk); 
        $display("Вход=%b -> Выход=%0d", rank_in, encoded_out);
        @(posedge clk);
        rank_in = 9'b000001000; 
        //repeat(2)@(posedge clk); 
        $display("Вход=%b -> Выход=%0d", rank_in, encoded_out);
        @(posedge clk);
        rank_in = 9'b100000000; 
        //repeat(2)@(posedge clk); 
        $display("Вход=%b -> Выход=%0d", rank_in, encoded_out);
        @(posedge clk);
        rank_in = 9'b000100000; 
        //repeat(2)@(posedge clk); 
        $display("Вход=%b -> Выход=%0d", rank_in, encoded_out);
        @(posedge clk);
        rank_in = 9'b000000000; 
        @(posedge clk);
        //repeat(2)@(posedge clk); 
        $display("Вход=%b -> Выход=%0d", rank_in, encoded_out);
    
        $display("Тестбенч завершен");
        $finish;
    end

endmodule
