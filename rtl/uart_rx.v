`timescale 1ns/1ps
module uart_rx #(parameter CLKS_PER_BIT = 4)(
    input clk,
    input rst,
    input rx,
    output reg [7:0] rx_data,
    output reg rx_valid,
    output reg frame_error
);
    localparam IDLE=2'b00, START=2'b01, DATA=2'b10, STOP=2'b11;
    reg [1:0] state;
    reg [7:0] shift_reg;
    reg [2:0] bit_index;
    reg [15:0] clk_count;
    reg rx_meta, rx_sync, rx_prev;

    // Synchroniser and edge detector
    always @(posedge clk or posedge rst)
        if (rst) begin
            rx_meta <= 1; rx_sync <= 1; rx_prev <= 1;
        end else begin
            rx_meta <= rx; rx_sync <= rx_meta; rx_prev <= rx_sync;
        end

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE; rx_data <= 0; shift_reg <= 0;
            rx_valid <= 0; frame_error <= 0; bit_index <= 0; clk_count <= 0;
        end else begin
            rx_valid <= 0;
            frame_error <= 0;
            case (state)
                IDLE: begin
                    clk_count <= 0;
                    bit_index <= 0;
                    if (rx_prev && !rx_sync) state <= START;
                end
                START:
                    if (clk_count < (CLKS_PER_BIT-1)/2) clk_count <= clk_count + 1;
                    else begin
                        clk_count <= 0;
                        state <= rx_sync ? IDLE : DATA;
                    end
                DATA:
                    if (clk_count < CLKS_PER_BIT-1) clk_count <= clk_count + 1;
                    else begin
                        clk_count <= 0;
                        shift_reg <= {rx_sync, shift_reg[7:1]};
                        if (bit_index < 7) bit_index <= bit_index + 1;
                        else begin bit_index <= 0; state <= STOP; end
                    end
                STOP:
                    if (clk_count < CLKS_PER_BIT-1) clk_count <= clk_count + 1;
                    else begin
                        clk_count <= 0;
                        state <= IDLE;
                        if (rx_sync) begin rx_data <= shift_reg; rx_valid <= 1; end
                        else frame_error <= 1;
                    end
            endcase
        end
    end
endmodule
