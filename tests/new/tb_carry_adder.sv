`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.03.2026 10:20:17
// Design Name: 
// Module Name: tb_carry_adder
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


module tb_carry_adder();
parameter WIDTH = 4;

    logic [WIDTH-1:0] a;
    logic [WIDTH-1:0] b;
    logic [WIDTH:0] sum;

    carry_adder #(.WIDTH(WIDTH)) DUT_3 
    (
        .a(a),
        .b(b),
        .sum(sum)
    );

    initial 
    begin
        for (int i = 0; i < 100; i++) 
        begin
            a = $urandom_range(0, 2**WIDTH-1);
            b = $urandom_range(0, 2**WIDTH-1);
            #10;
            if (sum !== a + b) 
            begin
                $error("Ошибка: a=%0d b=%0d sum=%0d ожидаемая сумма=%0d", a, b, sum, a+b);
            end
        end

        $display("Тестбенч пройден");
        $finish;

    end
endmodule
