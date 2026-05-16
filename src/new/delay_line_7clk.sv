`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.03.2026 19:18:56
// Design Name: 
// Module Name: delay_line_7clk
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


module delay_line_7clk #(parameter N_BITS = 8) 
(
    input  logic clk,
    input  logic [N_BITS-1:0] data_in,
    output logic [N_BITS-1:0] data_out
);

logic [N_BITS-1:0] stage [0:6]; 

always_ff@(posedge clk) 
    begin
        stage[0] <= data_in;
        stage[1] <= stage[0];
        stage[2] <= stage[1];
        stage[3] <= stage[2];
        stage[4] <= stage[3];
        stage[5] <= stage[4];
        stage[6] <= stage[5];
    end

assign data_out = stage[6];
endmodule
