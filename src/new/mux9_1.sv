`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.03.2026 20:00:06
// Design Name: 
// Module Name: mux9_1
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


module mux9_1#(parameter N_BITS = 8, parameter WIN_SIZE = 9)
(
    input  logic clk,
    input  logic [N_BITS-1:0] pixels [0:WIN_SIZE - 1],
    input  logic [3:0] sel,
    output logic [N_BITS-1:0] median_pixel
);

logic [N_BITS-1:0] mux_out;

always_comb 
    begin
        case(sel)
            4'd0: mux_out = pixels[0];
            4'd1: mux_out = pixels[1];
            4'd2: mux_out = pixels[2];
            4'd3: mux_out = pixels[3];
            4'd4: mux_out = pixels[4];
            4'd5: mux_out = pixels[5];
            4'd6: mux_out = pixels[6];
            4'd7: mux_out = pixels[7];
            4'd8: mux_out = pixels[8];
            default: mux_out = 8'd0;
        endcase
    end

always_ff@(posedge clk) median_pixel <= mux_out;

endmodule
