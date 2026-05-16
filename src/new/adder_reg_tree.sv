`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.03.2026 10:31:29
// Design Name: 
// Module Name: adder_reg_tree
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


module adder_reg_tree#(parameter WIN_SIZE = 9)
    (
    input wire clk,
    input logic [WIN_SIZE-1:0] bits,
    output logic [4:0] final_sum
    );
    logic [1:0] sum1_2, sum3_4, sum5_6, sum7_8;
    carry_adder #(.WIDTH(1)) Inst_add_1_2_fisrt_lvl (.a(bits[0]), .b(bits[1]), .sum(sum1_2));
    carry_adder #(.WIDTH(1)) Inst_add_3_4_fisrt_lvl (.a(bits[2]), .b(bits[3]), .sum(sum3_4));
    carry_adder #(.WIDTH(1)) Inst_add_5_6_fisrt_lvl (.a(bits[4]), .b(bits[5]), .sum(sum5_6));
    carry_adder #(.WIDTH(1)) Inst_add_7_8_fisrt_lvl (.a(bits[6]), .b(bits[7]), .sum(sum7_8));
    
    reg [1:0] r_sum1_2, r_sum3_4, r_sum5_6, r_sum7_8;
    reg r_bit_9_1lvl;
    
    always_ff@(posedge clk)
        begin
        r_sum1_2     <= sum1_2;
        r_sum3_4     <= sum3_4;
        r_sum5_6     <= sum5_6;
        r_sum7_8     <= sum7_8;
        r_bit_9_1lvl <= bits[8];
        end
    //------------------------------------------------------------------------------------------//
    logic [2:0] sum_1234, sum_5678;
    carry_adder #(.WIDTH(2)) Inst_add_1234_second_lvl (.a(r_sum1_2), .b(r_sum3_4), .sum(sum_1234));
    carry_adder #(.WIDTH(2)) Inst_add_5678_second_lvl (.a(r_sum5_6), .b(r_sum7_8), .sum(sum_5678));
    
    reg [2:0] r_sum_1234, r_sum_5678;
    reg r_bit_9_2lvl;
    
    always_ff@(posedge clk)
        begin
        r_sum_1234   <= sum_1234;
        r_sum_5678   <= sum_5678;
        r_bit_9_2lvl <= r_bit_9_1lvl;
        end
     //------------------------------------------------------------------------------------------//
     
     logic [3:0] sum_1_to_8;
     carry_adder #(.WIDTH(3)) Inst_add_1_to_8_third_lvl (.a(r_sum_1234), .b(r_sum_5678), .sum(sum_1_to_8));
     reg [3:0] r_sum_1_to_8;
     reg r_bit_9_3lvl;
     
    always_ff@(posedge clk)
        begin
        r_sum_1_to_8   <= sum_1_to_8;
        r_bit_9_3lvl   <= r_bit_9_2lvl;
        end
     //------------------------------------------------------------------------------------------//
     
     logic [4:0] all_sum;
     carry_adder #(.WIDTH(4)) Inst_all_sum_fourth_lvl (.a(r_sum_1_to_8), .b({3'b000, r_bit_9_3lvl}), .sum(all_sum));
     always_ff@(posedge clk)
        begin
//        final_sum <=  all_sum [3:0];
        final_sum <=  all_sum;
        end
endmodule
