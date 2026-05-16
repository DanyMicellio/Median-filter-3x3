`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.03.2026 11:20:21
// Design Name: 
// Module Name: tb_adder_reg_tree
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


module tb_adder_reg_tree();

    logic clk;
    logic [8:0] bits;
    logic [3:0] final_sum;
    localparam CLK_PERIOD = 10;
    adder_reg_tree DUT_4 
    (
        .clk(clk),
        .bits(bits),
        .final_sum(final_sum)
    );

    // генерация такта
    initial
    begin
    clk = 0;
    forever #(CLK_PERIOD/2) clk = ~clk;
    end 

    // простая проверка
    task check_errors(input logic [8:0] in_bits);
        int expected;
        expected = $countones(in_bits); //эта штука должна считать количество единичек вроде
        bits = in_bits;
        repeat (4) @(posedge clk); // ждём результата через 4 такта
        if (final_sum !== expected) 
        begin
            $error("Подсчет единичек с ошибкой: bits=%b ожидалось=%0d, получили=%0d", in_bits, expected, final_sum);
            //$finish;
        end
        else $display("Pass: bits=%b final_sum=%0d", in_bits, final_sum);
    endtask

    initial 
    begin
        // примеры
        check_errors(9'b000000000); // 0
        check_errors(9'b111111111); // 9
        check_errors(9'b100000001); // 2
        check_errors(9'b101010101); // 5

        // несколько случайных примеров
        for (int i = 0; i < 10; i++) 
            begin
            check_errors($urandom_range(0, 9'b111111111));
            end

        $display("Тестбенч пройден");
        $finish;
    end

endmodule
