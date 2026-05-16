`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.03.2026 18:38:16
// Design Name: 
// Module Name: rank_encoder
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


module rank_encoder#(parameter WIN_SIZE = 9)
(
    input clk,
    input  logic [WIN_SIZE-1:0] rank_in,  
    output logic [3:0] encoded_out 
);

logic [3:0] encoded_out_comb;

always_comb 
begin
    case(rank_in)
        9'b000000001: encoded_out_comb = 4'd0;
        9'b000000010: encoded_out_comb = 4'd1;
        9'b000000100: encoded_out_comb = 4'd2;
        9'b000001000: encoded_out_comb = 4'd3;
        9'b000010000: encoded_out_comb = 4'd4;
        9'b000100000: encoded_out_comb = 4'd5;
        9'b001000000: encoded_out_comb = 4'd6;
        9'b010000000: encoded_out_comb = 4'd7;
        9'b100000000: encoded_out_comb = 4'd8;
        default:      encoded_out_comb = 4'd0; 
    endcase
end

always_ff@(posedge clk) encoded_out <= encoded_out_comb;

endmodule
