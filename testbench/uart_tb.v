
`timescale 1ns/1ps

module uart_tb;

    reg clk;
    reg rst;
    reg tx_start;
    reg [7:0] tx_data;

    wire tx;
    wire tx_busy;
    wire [7:0] rx_data;
    wire rx_valid;

    integer errors;

    localparam CLKS_PER_BIT = 4;

    uart_tx #(
        .CLKS_PER_BIT(CLKS_PER_BIT)
    ) transmitter (
        .clk(clk),
        .rst(rst),
        .tx_start(tx_start),
        .tx_data(tx_data),
        .tx(tx),
        .tx_busy(tx_busy)
    );

    uart_rx #(
        .CLKS_PER_BIT(CLKS_PER_BIT)
    ) receiver (
        .clk(clk),
        .rst(rst),
        .rx(tx),
        .rx_data(rx_data),
        .rx_valid(rx_valid)
    );

    always #5 clk = ~clk;

    task send_byte;
        input [7:0] data;
        begin
            @(negedge clk);
            tx_data = data;
            tx_start = 1'b1;

            @(negedge clk);
            tx_start = 1'b0;

            wait(rx_valid == 1'b1);
            #1;

            if (rx_data === data)
                $display("PASS: Sent = %h, Received = %h",
                         data, rx_data);
            else begin
                $display("FAIL: Sent = %h, Received = %h",
                         data, rx_data);
                errors = errors + 1;
            end

            @(negedge clk);
        end
    endtask

    initial begin

        $dumpfile("uart.vcd");
        $dumpvars(0, uart_tb);

        clk = 0;
        rst = 1;
        tx_start = 0;
        tx_data = 0;
        errors = 0;

        repeat(3) @(negedge clk);
        rst = 0;

        send_byte(8'hA5);
        send_byte(8'h3C);
        send_byte(8'h00);
        send_byte(8'hFF);

        if (errors == 0)
            $display("ALL UART TESTS PASSED");
        else
            $display("TOTAL FAILURES: %0d", errors);

        $finish;
    end

    initial begin
        #10000;
        $display("ERROR: Simulation timeout");
        $finish;
    end

endmodule
