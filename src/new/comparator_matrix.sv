`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.03.2026 14:22:59
// Design Name: 
// Module Name: comparator_matrix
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


module comparator_matrix #(parameter N_BITS = 8, parameter WIN_SIZE = 9)
    (
     input logic [N_BITS-1:0] data [0:WIN_SIZE - 1],
     input logic clk,
     //output logic res_matrix [0:WIN_SIZE - 1][0:WIN_SIZE - 1]
     output logic [WIN_SIZE - 1:0] res_matrix [0:WIN_SIZE - 1]
     );
    //*********************************************************
//     logic [WIN_SIZE-1:0] comb_matrix [0:WIN_SIZE-1];
//     always_ff @(posedge clk) res_matrix <= comb_matrix;
     //********************************************************
     //результирующая матрица 9 строк и 9 столбцов. диагональ заполним нулями
     genvar i, j;
     generate
        for (i = 0; i<WIN_SIZE; i++)
            begin
            for (j = i; j<WIN_SIZE; j++)
                begin
                if (i!=j)
                    begin
                    Comparator Inst 
                    (
                        .a(data[i]),
                        .b(data[j]),
                        .clk(clk),
                        .P(res_matrix[i][j]),
                        .N(res_matrix[j][i])
//                        .P(comb_matrix[i][j]),
//                        .N(comb_matrix[j][i])
                    );
                    end
                else if (i == j)
                    begin
                    assign res_matrix[i][j] = 1'b0; //обнуляем диагональ
                    end
                end
            end
     endgenerate

endmodule
