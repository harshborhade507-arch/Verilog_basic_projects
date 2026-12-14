
module uart_rx (
    input wire clk,
    input wire rst,
    input wire rx,

    output reg [7:0] rx_data,
    output reg rx_valid
);

    parameter CLKS_PER_BIT = 16;

    reg [15:0] clk_count;
    reg [2:0] bit_index;
    reg [1:0] state;
    reg [7:0] rx_shift;

    localparam IDLE  = 2'b00;
    localparam START = 2'b01;
    localparam DATA  = 2'b10;
    localparam STOP  = 2'b11;

    always @(posedge clk) begin

        if (rst) begin
            state <= IDLE;
            clk_count <= 0;
            bit_index <= 0;
            rx_data <= 0;
            rx_shift <= 0;
            rx_valid <= 0;
        end

        else begin

            rx_valid <= 0;

            case (state)

                IDLE: begin
                    clk_count <= 0;
                    bit_index <= 0;

                    if (rx == 0)
                        state <= START;
                end

                START: begin

                    if (clk_count == (CLKS_PER_BIT/2)-1) begin
                        clk_count <= 0;

                        if (rx == 0)
                            state <= DATA;
                        else
                            state <= IDLE;
                    end
                    else
                        clk_count <= clk_count + 1;

                end

                DATA: begin

                    if (clk_count == CLKS_PER_BIT-1) begin
                        clk_count <= 0;

                        rx_shift[bit_index] <= rx;

                        if (bit_index == 7)
                            state <= STOP;
                        else
                            bit_index <= bit_index + 1;
                    end
                    else
                        clk_count <= clk_count + 1;

                end

                STOP: begin

                    if (clk_count == CLKS_PER_BIT-1) begin
                        clk_count <= 0;

                        if (rx == 1'b1) begin
                            rx_data <= rx_shift;
                            rx_valid <= 1'b1;
                        end

                        state <= IDLE;
                    end
                    else
                        clk_count <= clk_count + 1;

                end

            endcase
        end
    end

endmodule
