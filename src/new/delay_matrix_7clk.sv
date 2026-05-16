`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.03.2026 19:35:00
// Design Name: 
// Module Name: delay_matrix_7clk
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


module delay_matrix_7clk#(parameter N_BITS = 8, parameter WIN_SIZE = 9)
    (
     input  logic clk,
     input logic [N_BITS-1:0] data [0:WIN_SIZE - 1],
     output logic [N_BITS-1:0] data_out [0:WIN_SIZE - 1]
    );

genvar i;

    generate
        for(i = 0; i < WIN_SIZE; i++) 
            begin
                delay_line_7clk #(N_BITS) Inst 
                (
                    .clk(clk),
                    .data_in(data[i]),
                    .data_out(data_out[i])
                );
            end
    endgenerate

endmodule
