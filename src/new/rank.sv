`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.03.2026 17:46:34
// Design Name: 
// Module Name: rank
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


module rank #(parameter WIN_SIZE = 9)
    (
        input logic clk,
        input logic [4:0] rank_in [0:WIN_SIZE-1],
        output logic [WIN_SIZE-1:0] rank_out
    );
    logic [WIN_SIZE-1:0] rank_out_comb;
    integer i;
    always_comb
        begin
        for (i = 0; i < WIN_SIZE; i++)
            begin
            if (rank_in[i]==4) rank_out_comb[i] = 1'b1;
            else rank_out_comb[i] = 1'b0;
            end
        end

    always_ff@(posedge clk)
        begin
        rank_out <= rank_out_comb;
        end
endmodule
