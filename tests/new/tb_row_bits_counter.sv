`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.03.2026 12:13:22
// Design Name: 
// Module Name: tb_row_bits_counter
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


module tb_row_bits_counter();
    logic clk;
    localparam CLK_PERIOD = 10;
    logic [8:0] comp_matrix [0:8];
    logic [3:0] row_sums [0:8];

    initial
        begin
        clk = 0;
        forever #(CLK_PERIOD/2) clk = ~clk;
        end 

    row_bits_counter DUT_5 
    (
        .clk(clk),
        .comp_matrix(comp_matrix),
        .row_sums(row_sums)
    );

    initial 
        begin
            int i;
            for (i = 0; i < 9; i++) comp_matrix[i] = 9'b000000000;
            #20;
            $display("Все нули: row_sums = %p", row_sums);
            comp_matrix[0] = 9'b101010101; // 5 единиц
            comp_matrix[1] = 9'b111100000; // 4 единицы
            comp_matrix[2] = 9'b000011111; // 5 единиц
            comp_matrix[3] = 9'b111111111; // 9 единиц
            comp_matrix[4] = 9'b000000001; // 1 единица
            comp_matrix[5] = 9'b010101010; // 4 единицы
            comp_matrix[6] = 9'b001001001; // 3 единицы
            comp_matrix[7] = 9'b011011011; // 6 единиц
            comp_matrix[8] = 9'b100000001; // 2 единицы
            repeat(5) @(posedge clk);
            
            for (i = 0; i < 9; i++) $display("row %0d sum = %0d", i, row_sums[i]);
    
            $display("Тестбенч пройден");
            $finish;
        end
endmodule
