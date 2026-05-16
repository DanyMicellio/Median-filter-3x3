`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.04.2026 12:15:18
// Design Name: 
// Module Name: tb_bmp_color_file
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


module tb_bmp_color_file;

localparam WIDTH  = 320;
localparam HEIGHT = 320;
localparam DELAY = 7;
localparam CLK_PERIOD = 10;

logic clk;
initial 
begin
    clk = 0;
    forever #(CLK_PERIOD/2) clk = ~clk;
    end

logic [7:0] data_in_R [0:8];
logic [7:0] data_in_G [0:8];
logic [7:0] data_in_B [0:8];

logic [7:0] median_R;
logic [7:0] median_G;
logic [7:0] median_B;

top_median_filter DUT_R (
    .clk(clk),
    .data_in(data_in_R),
    .median_pixel(median_R)
);

top_median_filter DUT_G (
    .clk(clk),
    .data_in(data_in_G),
    .median_pixel(median_G)
);

top_median_filter DUT_B (
    .clk(clk),
    .data_in(data_in_B),
    .median_pixel(median_B)
);

byte file_data[];

logic [7:0] img_in_R [0:HEIGHT-1][0:WIDTH-1];
logic [7:0] img_in_G [0:HEIGHT-1][0:WIDTH-1];
logic [7:0] img_in_B [0:HEIGHT-1][0:WIDTH-1];

logic [7:0] img_out_R [0:HEIGHT-1][0:WIDTH-1];
logic [7:0] img_out_G [0:HEIGHT-1][0:WIDTH-1];
logic [7:0] img_out_B [0:HEIGHT-1][0:WIDTH-1];

int offset;
int row_size;
int x_pipe [0:DELAY];
int y_pipe [0:DELAY];

initial 
begin

    int fd, fd2;
    int file_size;
    //fd = $fopen("output_rayn_gosling_copy.bmp", "rb");
    fd = $fopen("modified_color_stars.bmp", "rb");
    if (fd == 0) 
    begin
        $display("ERROR: файл не найден");
        $stop;
    end

    $fseek(fd, 0, 2);
    file_size = $ftell(fd);
    $fseek(fd, 0, 0);

    $display("FILE_SIZE = %0d", file_size);
    file_data = new[file_size];
    $fread(file_data, fd);
    $fclose(fd);
    offset = {file_data[13], file_data[12], file_data[11], file_data[10]};
    $display("OFFSET = %0d", offset);
    row_size = ((WIDTH*3 + 3)/4)*4;
    $display("ROW_SIZE = %0d", row_size);

    for (int y = 0; y < HEIGHT; y++) begin
        for (int x = 0; x < WIDTH; x++) begin

            int addr = offset + y*row_size + x*3;

            img_in_B[y][x] = file_data[addr+0];
            img_in_G[y][x] = file_data[addr+1];
            img_in_R[y][x] = file_data[addr+2];

        end
    end
    
    
    for (int y = 1; y < HEIGHT-1; y++) begin
        for (int x = 1; x < WIDTH-1; x++) begin

            data_in_R[0] = img_in_R[y-1][x-1];
            data_in_R[1] = img_in_R[y-1][x];
            data_in_R[2] = img_in_R[y-1][x+1];

            data_in_R[3] = img_in_R[y][x-1];
            data_in_R[4] = img_in_R[y][x];
            data_in_R[5] = img_in_R[y][x+1];

            data_in_R[6] = img_in_R[y+1][x-1];
            data_in_R[7] = img_in_R[y+1][x];
            data_in_R[8] = img_in_R[y+1][x+1];

            data_in_G[0] = img_in_G[y-1][x-1];
            data_in_G[1] = img_in_G[y-1][x];
            data_in_G[2] = img_in_G[y-1][x+1];

            data_in_G[3] = img_in_G[y][x-1];
            data_in_G[4] = img_in_G[y][x];
            data_in_G[5] = img_in_G[y][x+1];

            data_in_G[6] = img_in_G[y+1][x-1];
            data_in_G[7] = img_in_G[y+1][x];
            data_in_G[8] = img_in_G[y+1][x+1];

            data_in_B[0] = img_in_B[y-1][x-1];
            data_in_B[1] = img_in_B[y-1][x];
            data_in_B[2] = img_in_B[y-1][x+1];

            data_in_B[3] = img_in_B[y][x-1];
            data_in_B[4] = img_in_B[y][x];
            data_in_B[5] = img_in_B[y][x+1];

            data_in_B[6] = img_in_B[y+1][x-1];
            data_in_B[7] = img_in_B[y+1][x];
            data_in_B[8] = img_in_B[y+1][x+1];

            for (int i=DELAY;i>0;i--) begin
                x_pipe[i] = x_pipe[i-1];
                y_pipe[i] = y_pipe[i-1];
            end
            
            x_pipe[0] = x;
            y_pipe[0] = y;

            @(posedge clk);
            img_out_R[y_pipe[DELAY]][x_pipe[DELAY]] = median_R;
            img_out_G[y_pipe[DELAY]][x_pipe[DELAY]] = median_G; 
            img_out_B[y_pipe[DELAY]][x_pipe[DELAY]] = median_B;
            
            if (x == WIDTH-2 && y == HEIGHT-2) begin
                for(int i=0; i<DELAY; i++) begin
                @(posedge clk);
                img_out_R[HEIGHT-2][WIDTH-1-DELAY+i] = median_R;
                img_out_G[HEIGHT-2][WIDTH-1-DELAY+i] = median_G; 
                img_out_B[HEIGHT-2][WIDTH-1-DELAY+i] = median_B;
                end
            end
        end
    end

    for (int y = 1; y < HEIGHT-1; y++) begin
        for (int x = 1; x < WIDTH-1; x++) begin

            int addr = offset + y*row_size + x*3;

            file_data[addr+0] = img_out_B[y][x];
            file_data[addr+1] = img_out_G[y][x];
            file_data[addr+2] = img_out_R[y][x];

        end
    end

    $display("Начало записи");
    fd2 = $fopen("output_color_stars.bmp", "wb");
    //fd2 = $fopen("output_rayn_gosling_copy_mod.bmp", "wb");
    if (fd2 == 0) 
        begin
            $display("ERROR: не можем создать выходной файл");
            $stop;
        end

    foreach (file_data[i]) 
        begin
            $fwrite(fd2, "%c", file_data[i]);
        end

    $fclose(fd2);
    $display("Конец записи");
    $finish;

end

endmodule
