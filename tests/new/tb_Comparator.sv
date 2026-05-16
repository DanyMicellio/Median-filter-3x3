`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.03.2026 17:22:29
// Design Name: 
// Module Name: tb_Comparator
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


module tb_Comparator();

    localparam N_BITS = 8;
    localparam CLK_PERIOD = 10;
    logic [N_BITS-1:0] a;
    logic [N_BITS-1:0] b;
    logic P;
    logic N;
    logic clk;

    Comparator DUT_1
        (
        .clk(clk),   
        .a(a),
        .b(b),
        .P(P),
        .N (N)
        );
    initial
        begin
        clk = 0;
        forever
            begin
            #(CLK_PERIOD/2) clk =~clk;
            end
        end
    
    initial
        begin
        @(posedge clk)
        a <= 8'd100;
        b <= 8'd54;
        @(posedge clk)
        a <= 8'd10;
        b <= 8'd10;
        @(posedge clk)
        a <= 8'd5;
        b <= 8'd15;
        @(posedge clk)
        a <= 8'd50;
        b <= 8'd15;
        @(posedge clk)
        a <= 8'd50;
        b <= 8'd210;
        end
endmodule
