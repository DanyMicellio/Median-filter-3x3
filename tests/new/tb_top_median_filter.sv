`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 23.03.2026 17:31:06
// Design Name: 
// Module Name: tb_top_median_filter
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


module tb_top_median_filter();
localparam N_BITS = 8;
localparam WIN_SIZE = 9;
localparam CLK_PERIOD = 10;
logic clk;
logic [N_BITS-1:0] data_in [0:WIN_SIZE-1];
logic [N_BITS-1:0] median_pixel;


top_median_filter #(.N_BITS(N_BITS), .WIN_SIZE(WIN_SIZE)) 
DUT_11 
(
    .clk(clk),
    .data_in(data_in),
    .median_pixel(median_pixel)
);


initial 
    begin
        clk = 0;
        forever #(CLK_PERIOD/2) clk = ~clk;
    end

task check_errors
(
    input logic [N_BITS-1:0] test_vec [0:WIN_SIZE-1],
    input logic [N_BITS-1:0] expected
);
    int i;
    @(posedge clk);
    for (i = 0; i < WIN_SIZE; i++)
        data_in[i] = test_vec[i];
    repeat (8) @(posedge clk);
    if (median_pixel !== expected) 
        begin
            $error("Ошибка!: ожидали=%0d получили=%0d", expected, median_pixel);
            $finish;
        end
    else 
        begin
            $display("OK: median_pixel=%0d", median_pixel);
        end

endtask

initial 
    begin
        logic [7:0] vec [0:8];
        vec = '{8'd15,8'd15,8'd15,8'd15,8'd15,8'd15,8'd15,8'd15,8'd15};
        check_errors(vec, 8'd15);
    
        vec = '{1,2,3,4,5,6,7,8,9};
        check_errors(vec, 8'd5);
    
        vec = '{9,8,7,6,5,4,3,2,1};
        check_errors(vec, 8'd5);
    
        vec = '{13,45,67,2,43,13,109,88,126};
        check_errors(vec, 8'd45);

        repeat (5) 
        begin
            for (int i = 0; i < WIN_SIZE; i++) vec[i] = $urandom_range(0,255);
            @(posedge clk);
            for (int i = 0; i < WIN_SIZE; i++) data_in[i] = vec[i];
            repeat (8) @(posedge clk);
            $display("рандомный тест -> median_pixel=%0d", median_pixel);
        end
    
        $display("Все тесты завершены!");
        $finish;
    
    end

endmodule
