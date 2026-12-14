
module uart_tb;

    reg clk;
    reg rst;
    reg tx_start;
    reg [7:0] tx_data;

    wire tx;
    wire tx_busy;

    wire [7:0] rx_data;
    wire rx_valid;

    // Transmitter
    uart_tx #(
        .CLKS_PER_BIT(16)
    ) transmitter (
        .clk(clk),
        .rst(rst),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx(tx),
        .tx_busy(tx_busy)
    );

    // Receiver
    uart_rx #(
        .CLKS_PER_BIT(16)
    ) receiver (
        .clk(clk),
        .rst(rst),
        .rx(tx),
        .rx_data(rx_data),
        .rx_valid(rx_valid)
    );

    // 50 MHz clock
    always #10 clk = ~clk;

    initial begin

        clk = 0;
        rst = 1;
        tx_start = 0;
        tx_data = 0;

        // Reset
        repeat(5) @(negedge clk);
        rst = 0;

        // Transmit A5
        @(negedge clk);
        tx_data = 8'hA5;
        tx_start = 1;

        @(negedge clk);
        tx_start = 0;

        // Wait for reception
        wait(rx_valid == 1'b1);

        $display("--------------------------------");
        $display("Transmitted Data = %h", tx_data);
        $display("Received Data    = %h", rx_data);

        if (rx_data == tx_data)
            $display("TEST PASSED");
        else
            $display("TEST FAILED");

        $display("--------------------------------");

        // Allow simulation to finish
        @(negedge clk);
        $finish;

    end

endmodule
