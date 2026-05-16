`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.03.2026 19:42:45
// Design Name: 
// Module Name: tb_delay_matrix_7clk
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


module tb_delay_matrix_7clk();
localparam  WIN_SIZE = 9;
localparam N_BITS = 8;
localparam CLK_PERIOD = 10;
logic clk;
logic [N_BITS-1:0] data [0:WIN_SIZE - 1];
logic [N_BITS-1:0] data_out [0:WIN_SIZE - 1];

delay_matrix_7clk #(N_BITS) DUT_9 
    (
        .clk(clk),
        .data(data),
        .data_out(data_out)
    );

initial 
    begin
        clk = 0;
        forever #(CLK_PERIOD/2) clk = ~clk;
    end


initial 
    begin
    
        data = '{default:0};
        @(posedge clk)
        data = '{8'd1,8'd2,8'd3,8'd4,8'd5,8'd6,8'd7,8'd8,8'd9};
        @(posedge clk)
        data = '{8'd10,8'd11,8'd12,8'd13,8'd14,8'd15,8'd16,8'd17,8'd18};
        @(posedge clk)
        data = '{8'd21,8'd22,8'd23,8'd24,8'd25,8'd26,8'd27,8'd28,8'd29};
        repeat(15) @(posedge clk);
        $finish;
    
    end

endmodule
