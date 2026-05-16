`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.03.2026 14:49:02
// Design Name: 
// Module Name: tb_comparator_matrix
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


module tb_comparator_matrix();
localparam N_BITS = 8;
logic [N_BITS-1 : 0] vector [0:8];
logic [8:0] res_matrix [0:8];
logic clk;
localparam CLK_PERIOD = 10;
    //формируем клок
    initial
        begin
        clk = 0;
        forever
            begin
            #(CLK_PERIOD/2) clk =~clk;
            end
        end

    //таск для поиска ошибок при составлении матрицы (опциональная штука)
  task check_errors (input logic [N_BITS-1 : 0] test_byte [0:8]);
  int i, j;
  logic true_res; //введем некоторый эталон
          for (i = 0; i<9; i++)
            begin
            for (j = 0; j<9; j++)
                begin
                if (i == j)
                    begin
                    if (res_matrix[i][j] !== 1'b0) 
                        begin
                        $error("Ошибка инициализации диагонали: P[%0d][%0d] = %b", i, j, res_matrix[i][j]);
                        $finish;
                        end
                    end
                else
                    begin
//                    true_res = (test_byte[i] > test_byte[j]) ? 1 : 0;
//                    if (res_matrix[i][j] !== true_res) 
//                        begin
//                        $error("Ошибка сравнения: P[%0d][%0d] = %b, expected %b", i, j, res_matrix[i][j], true_res);
//                        end
                    if (res_matrix[i][j] !== ~res_matrix[j][i])
                        begin
                        $error("Ошибка симметрии относительно диагонали: P[%0d][%0d] vs P[%0d][%0d]", i, j, j, i);
                        $finish;
                        end
                    end
                end
            end
  endtask
  //рассмотрим разные случаи входных воздействий
  initial
      begin 
      int i;
      //logic [N_BITS-1 : 0] vector [0:8];
      @(posedge clk);
      for (i = 0; i<9; i++) vector[i] = 8'd15;
      @(posedge clk);
      check_errors(vector); //9 одинаковых значений
      
      @(posedge clk)
      for (i = 0; i<9; i++) vector[i] = 8'd15+i;
      @(posedge clk);
      check_errors(vector); //9 нарастающих значений
      
      @(posedge clk);
      for (i = 0; i<9; i++) vector[i] = 8'd150-i;
      @(posedge clk);
      check_errors(vector); //9 убывающих значений
      
      @(posedge clk);
      vector = {8'd3, 8'd26, 8'd26, 8'd26, 8'd15, 8'd11, 8'd17, 8'd17, 8'd17};
      @(posedge clk);
      check_errors(vector); //9 значений из ТЗ
      
      @(posedge clk);
      repeat (5) 
          begin
              for (i = 0; i < 9; i++) vector[i] = $urandom_range(0,255);
              @(posedge clk);
              check_errors(vector);
              @(posedge clk); //5 рандомных проверок
          end

        $display("Тестбенч пройден");
        $finish;
      end
      
 comparator_matrix DUT 
    (
        .data(vector),
        .clk(clk),
        .res_matrix(res_matrix)
    );
endmodule
