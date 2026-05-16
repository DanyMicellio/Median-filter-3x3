`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.03.2026 12:11:03
// Design Name: 
// Module Name: row_bits_counter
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


module row_bits_counter#(parameter WIN_SIZE = 9)
    (
        input  logic  clk,
        input  logic [WIN_SIZE-1:0]  comp_matrix [0:WIN_SIZE-1],
        output logic [4:0]  row_sums [0:WIN_SIZE-1]       
    );

    genvar i;
    generate
        for (i = 0; i < WIN_SIZE; i++) 
        begin
            adder_reg_tree gen_inst (
                .clk(clk),
                .bits(comp_matrix[i]),
                .final_sum(row_sums[i])
            );
        end
    endgenerate
endmodule
