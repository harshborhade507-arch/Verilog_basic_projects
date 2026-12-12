
module fifo (
    input clk,
    input rst,
    input wr_en,
    input rd_en,
    input [7:0] data_in,
    output reg [7:0] data_out,
    output full,
    output empty
);

    reg [7:0] mem [0:15];

    reg [4:0] wr_ptr;
    reg [4:0] rd_ptr;
    reg [4:0] count;

    assign full  = (count == 16);
    assign empty = (count == 0);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            wr_ptr   <= 0;
            rd_ptr   <= 0;
            count    <= 0;
            data_out <= 0;
        end
        else begin

            case ({wr_en && !full, rd_en && !empty})

                2'b10: begin
                    mem[wr_ptr[3:0]] <= data_in;
                    wr_ptr <= wr_ptr + 1;
                    count <= count + 1;
                end

                2'b01: begin
                    data_out <= mem[rd_ptr[3:0]];
                    rd_ptr <= rd_ptr + 1;
                    count <= count - 1;
                end

                2'b11: begin
                    mem[wr_ptr[3:0]] <= data_in;
                    data_out <= mem[rd_ptr[3:0]];
                    wr_ptr <= wr_ptr + 1;
                    rd_ptr <= rd_ptr + 1;
                end

                default: begin
                end

            endcase
        end
    end

endmodule
