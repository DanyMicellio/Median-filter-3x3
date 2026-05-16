`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09.03.2026 10:14:23
// Design Name: 
// Module Name: carry_adder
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


module carry_adder #(parameter WIDTH = 1)(
    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,

    output logic [WIDTH:0] sum //расширим битность выходного значени€ сразу
);
    logic [WIDTH:0] carry;
    logic [WIDTH-1:0] sum_r;

    assign carry[0] = 1'b0;

    genvar i;
    generate
        for (i = 0; i < WIDTH; i++) 
        begin
            full_adder Inst_1 (
                .a   (a[i]),
                .b   (b[i]),
                .cin (carry[i]),
                .sum (sum_r[i]),
                .cout(carry[i+1])
            );
        end
    endgenerate

    assign sum = {carry[WIDTH], sum_r};
endmodule
