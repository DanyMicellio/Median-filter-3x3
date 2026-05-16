`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.03.2026 17:16:25
// Design Name: 
// Module Name: top_median_filter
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


module top_median_filter#(parameter N_BITS = 8, WIN_SIZE = 9)
(
    input  logic clk,
    input  logic [N_BITS-1:0] data_in [0:WIN_SIZE-1],
    output logic [N_BITS-1:0] median_pixel
);


logic [WIN_SIZE-1:0] comp_matrix [0:WIN_SIZE-1];
logic [4:0] row_sums [0:WIN_SIZE-1];

logic [WIN_SIZE-1:0] rank_out;
logic [3:0] encoded_index;

logic [N_BITS-1:0] delayed_pixels [0:WIN_SIZE-1];

    comparator_matrix #(.N_BITS(N_BITS), .WIN_SIZE(WIN_SIZE)) 
    Top_inst_1 
    (
        .data(data_in),
        .clk(clk),
        .res_matrix(comp_matrix)
    );

    row_bits_counter #(.WIN_SIZE(WIN_SIZE)) 
    Top_inst_2 
    (
        .clk(clk),
        .comp_matrix(comp_matrix),
        .row_sums(row_sums)
    );


    rank #(.WIN_SIZE(WIN_SIZE)) 
    Top_inst_3 
    (
        .clk(clk),
        .rank_in(row_sums),
        .rank_out(rank_out)
    );


    rank_encoder #(.WIN_SIZE(WIN_SIZE)) 
    Top_inst_4 
    (
        .clk(clk),
        .rank_in(rank_out),
        .encoded_out(encoded_index)
    );
    
    
    delay_matrix_7clk #(.N_BITS(N_BITS), .WIN_SIZE(WIN_SIZE)) 
    Top_inst_5
    (
        .clk(clk),
        .data(data_in),
        .data_out(delayed_pixels)
    );
    
    mux9_1 #(.N_BITS(N_BITS), .WIN_SIZE(WIN_SIZE)) 
    Top_inst_6 
    (
        .clk(clk),
        .pixels(delayed_pixels),
        .sel(encoded_index),
        .median_pixel(median_pixel)
    );
endmodule
