`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.03.2026 09:54:00
// Design Name: 
// Module Name: tb_full_adder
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


module tb_full_adder();
    logic a;
    logic b;
    logic cin;

    logic sum;
    logic cout;

    full_adder DUT_2 (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial 
    begin

        $display("a b cin | sum cout");

        for (int i = 0; i < 8; i++) 
        begin
            {a,b,cin} = i;
            #10;
            $display("input: %0d %0d %0d  | output: %0d %0d", a,b,cin,sum,cout);
        end
        $finish;
    end
endmodule
