`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.03.2026 13:40:32
// Design Name: 
// Module Name: Comparator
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


module Comparator #(parameter N_BITS = 8)
    (
    input clk, //добавили клок
    input logic [N_BITS-1:0] a,
    input logic [N_BITS-1:0] b,
    output logic P,
    output logic N
    );
always_ff@(posedge clk)
    begin
    if (a>b)
        begin
        P <= 1;
        N <= 0;
        end
    else
        begin
        P <= 0;
        N <= 1;
        end
    end

endmodule
