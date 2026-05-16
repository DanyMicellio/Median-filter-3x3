`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.04.2026 19:32:55
// Design Name: 
// Module Name: tb_bmp_file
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


module tb_bmp_file;
localparam DELAY = 7;
localparam WIDTH  = 320;
localparam HEIGHT = 320;
localparam CLK_PERIOD = 10;
logic clk;
logic [7:0] data_in [0:8];
logic [7:0] median_pixel;
initial 
begin
    clk = 0;
    forever #(CLK_PERIOD/2) clk = ~clk;
    end

top_median_filter DUT_12 (
    .clk(clk),
    .data_in(data_in),
    .median_pixel(median_pixel)
);

byte file_data[]; //динамический массив

logic [7:0] img_in  [0:HEIGHT-1][0:WIDTH-1];
logic [7:0] img_out [0:HEIGHT-1][0:WIDTH-1];

int offset;
int row_size;
int x_pipe [0:DELAY]; //для задержки
int y_pipe [0:DELAY];

initial 
begin

    int fd, fd2;
    int file_size;
    fd = $fopen("modified_stars.bmp", "rb");
    if (fd == 0) 
        begin
            $display("ERROR: файл не найден"); //esli fail ne nashli
            $stop;
        end
    
    $fseek(fd, 0, 2);
    file_size = $ftell(fd); // razmer faila
    $fseek(fd, 0, 0);

    $display("FILE_SIZE = %0d", file_size);
    file_data = new[file_size];
    $fread(file_data, fd);
    $fclose(fd);
    offset = {file_data[13], file_data[12], file_data[11], file_data[10]};
    $display("OFFSET = %0d", offset);
    row_size = ((WIDTH*3 + 3)/4)*4;
    $display("ROW_SIZE = %0d", row_size);
//    for (int y=0; y<HEIGHT; y++) 
//    begin
//        for (int x=0; x<WIDTH; x++) begin
//            img_out[y][x] = img_in[y][x];
//    end
//    end
    for (int y = 0; y < HEIGHT; y++) begin
        for (int x = 0; x < WIDTH; x++) begin
            int addr = offset + y*row_size + x*3;
            img_in[y][x] = file_data[addr+2]; 

        end
    end


    for (int y = 1; y < HEIGHT-1; y++) begin
        for (int x = 1; x < WIDTH-1; x++) begin
        
            data_in[0] = img_in[y-1][x-1];
            data_in[1] = img_in[y-1][x];
            data_in[2] = img_in[y-1][x+1];

            data_in[3] = img_in[y][x-1];
            data_in[4] = img_in[y][x];
            data_in[5] = img_in[y][x+1];

            data_in[6] = img_in[y+1][x-1];
            data_in[7] = img_in[y+1][x];
            data_in[8] = img_in[y+1][x+1];

            for (int i=DELAY;i>0;i--) begin
                x_pipe[i] = x_pipe[i-1];
                y_pipe[i] = y_pipe[i-1];
            end

            x_pipe[0] = x;
            y_pipe[0] = y;

//            @(posedge clk);
            @(posedge clk);
            img_out[y_pipe[DELAY]][x_pipe[DELAY]] = median_pixel;
            if (x == WIDTH-2 && y == HEIGHT-2) begin
                for(int i=0; i<DELAY; i++) begin
                @(posedge clk);
                img_out[HEIGHT-2][WIDTH-1-DELAY+i] = median_pixel;
                end
            end

        end
    end

    for (int y = 1; y < HEIGHT-1; y++) begin
        for (int x = 1; x < WIDTH-1; x++) begin

            int addr = offset + y*row_size + x*3;

            file_data[addr+0] = img_out[y][x]; 
            file_data[addr+1] = img_out[y][x]; 
            file_data[addr+2] = img_out[y][x]; 

        end
    end
    //начало записи в файл
    $display("Начало записи");
    fd2 = $fopen("output_stars.bmp", "wb");
    if (fd2 == 0) 
        begin
            $display("ERROR: не можем создать выходной файл"); //proverka chto file is opened
            $stop;
        end

    foreach (file_data[i]) //dlya zapisi v fail
        begin
            $fwrite(fd2, "%c", file_data[i]);
        end
    $fclose(fd2);
    $display("Конец записи");
    $finish;

end
endmodule

