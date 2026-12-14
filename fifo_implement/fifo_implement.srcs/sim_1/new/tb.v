`timescale 1ns / 1ps

module fifo_tb;

    reg clk, rst;
    reg wr_en, rd_en;
    reg [7:0] data_in;
    wire [7:0] data_out;
    wire full, empty;

    fifo uut (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    always #5 clk = ~clk;

    initial begin

        clk = 0;
        rst = 1;
        wr_en = 0;
        rd_en = 0;
        data_in = 0;

        #10 rst = 0;

        // Write 
        #10 wr_en = 1;
        data_in = 8'h11;
        #10 data_in = 8'h22;
        #10 data_in = 8'h33;
        #10 data_in = 8'h44;

        #10 wr_en = 0;

        // Read 
        #10 rd_en = 1;
        #40 rd_en = 0;

        #20 $finish;

    end

    initial begin
        $monitor("Time=%0t | Write=%b | Read=%b | Input=%h | Output=%h | Full=%b | Empty=%b",
                 $time, wr_en, rd_en, data_in, data_out, full, empty);
    end

endmodule
